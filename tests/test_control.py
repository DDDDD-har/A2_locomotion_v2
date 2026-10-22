import unittest,json
from dataclasses import asdict
from a2_locomotion.control.mapping import JointMap
from a2_locomotion.control.history import History
from a2_locomotion.control.actions import PositionAction
from a2_locomotion.control.commands import CommandSchedule
from a2_locomotion.control.observations import Field,ObservationSchema
from a2_locomotion.task.rewards import velocity_tracking_rate,integrate_rate
from a2_locomotion.task.terminations import termination
from a2_locomotion.task.curriculum import eligible

class Tests(unittest.TestCase):
    def test_joint_permutation_and_inverse(self):
        m=JointMap(('left','right','knee'),('knee','left','right'))
        self.assertEqual(m.apply((10,20,30)),(30,10,20))
        self.assertEqual(JointMap(m.target,m.source).apply(m.apply((10,20,30))),(10,20,30))
        with self.assertRaises(ValueError): JointMap(('a','b'),('a','a'))
        with self.assertRaises(ValueError): JointMap(('a','b'),('a',))

    def test_history_timing_reset_and_read_invariance(self):
        a=History(2,3,initialization='repeat',order='oldest_first')
        b=History(2,3,initialization='repeat',order='oldest_first')
        for h in [a,b]:h.reset((1,2))
        for tick in range(1,5):
            for _ in range(20):a.read() # emulate extra recorder/observation reads
            a.advance(tick,(tick,10+tick)); b.advance(tick,(tick,10+tick))
            self.assertEqual(a.read(),b.read())
        self.assertEqual(a.read(),(2,12,3,13,4,14))
        with self.assertRaises(ValueError):a.advance(4,(0,0))
        with self.assertRaises(ValueError):a.advance(6,(0,0))
        before=b.read();a.reset((9,9));self.assertEqual(b.read(),before)
        self.assertEqual(a.read(),(9,9)*3)

    def test_newest_zero_prefix_and_atomic_rejection(self):
        h=History(1,3,initialization='zero_prefix',order='newest_first');h.reset((7,))
        self.assertEqual(h.read(),(7,0,0))
        with self.assertRaises(ValueError):h.advance(1,(float('nan'),))
        self.assertEqual(h.tick,0);h.advance(1,(8,));self.assertEqual(h.read(),(8,7,0))

    def test_action_order_and_serialized_reproduction(self):
        a=PositionAction((.5,2.),(-.1,.2),(-1.,-2.),(1.,2.))
        result=a.apply((3,-3));self.assertEqual(result['target'],(.4,-3.8))
        self.assertEqual(result['saturated'],(True,True))
        b=PositionAction(**{k:tuple(v) for k,v in json.loads(json.dumps(asdict(a))).items()})
        self.assertEqual(b.apply((3,-3)),result)
        with self.assertRaises(ValueError):a.apply((float('nan'),0))

    def test_command_boundaries(self):
        s=CommandSchedule(((2,(0,0,0)),(3,(.2,0,0)),(2,(0,0,0)),(1,(.2,0,0))))
        self.assertEqual([s.at(i)[0] for i in range(8)],[0,0,.2,.2,.2,0,0,.2])
        with self.assertRaises(IndexError):s.at(8)

    def test_explicit_observations(self):
        s=ObservationSchema((Field('q',2,'rad','joint',1),Field('w',1,'rad/s','body',.5)))
        self.assertEqual(s.assemble({'w':[4],'q':[1,2]}),(1,2,2))
        with self.assertRaises(ValueError):s.assemble({'q':[1,2]})

    def test_reward_dt_and_gates(self):
        r=velocity_tracking_rate((.3,0),(0,0),.5)
        self.assertAlmostEqual(sum(integrate_rate(r,.01) for _ in range(100)),r)
        self.assertFalse(eligible({'stand':True},('stand','walk')))
        self.assertEqual(termination(height=1,tilt=0,elapsed=10,minimum_height=.5,maximum_tilt=.8,horizon=10)['truncated'],True)
        self.assertEqual(termination(height=float('nan'),tilt=0,elapsed=0,minimum_height=.5,maximum_tilt=.8,horizon=10)['reason'],'nonfinite')
if __name__=='__main__':unittest.main()
