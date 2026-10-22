// Offline numerical check of the supplied solver. No ROS or hardware linkage.
#include "LoopAnkleAnalyticalSolver.h"
#include "ClosedAnkleWristParam.h"
#include <algorithm>
#include <iostream>
#include <iomanip>

int main() {
  zy::ClosedAnkleWristParam p;
  double roundtrip = 0, jacobian = 0, power = 0, motor_max = 0;
  int samples = 0, nonfinite = 0;
  for (int side = 0; side < 2; ++side) {
    zy::LoopAnkleAnalyticalSolver solver;
    solver.SetLinkLength(p.ankle_d, p.ankle_l,
                        side == 0 ? p.ankle_h2 : p.ankle_h1,
                        side == 0 ? p.ankle_h1 : p.ankle_h2);
    // Interior diagnostic envelope, NOT certification of the entire workspace.
    for (int ip = 0; ip <= 32; ++ip) {
      for (int ir = 0; ir <= 16; ++ir) {
        Eigen::Vector2d q(-0.32 + ip * 0.01, -0.04 + ir * 0.005);
        Eigen::Vector2d m = solver.IK(q);
        Eigen::Vector2d back = solver.FK(m);
        solver.UpdateJ1(m);
        Eigen::Matrix2d analytical, numeric;
        const double eps = 1e-6;
        for (int axis = 0; axis < 2; ++axis) {
          Eigen::Vector2d unit = Eigen::Vector2d::Zero();
          unit[axis] = 1;
          analytical.col(axis) = solver.DFK(unit);
          numeric.col(axis) = (solver.FK(m + eps * unit) - solver.FK(m - eps * unit)) / (2 * eps);
        }
        Eigen::Vector2d v(0.3, -0.2), tau(12.0, -7.0);
        Eigen::Vector2d vm = solver.DIK(v), tm = solver.IDyn(tau);
        ++samples;
        if (!m.allFinite() || !back.allFinite() || !analytical.allFinite() ||
            !numeric.allFinite() || !vm.allFinite() || !tm.allFinite()) {
          ++nonfinite;
          continue;
        }
        roundtrip = std::max(roundtrip, (back - q).cwiseAbs().maxCoeff());
        jacobian = std::max(jacobian, (analytical - numeric).cwiseAbs().maxCoeff());
        power = std::max(power, std::abs(tau.dot(v) - tm.dot(vm)));
        motor_max = std::max(motor_max, m.cwiseAbs().maxCoeff());
      }
    }
  }
  std::cout << std::setprecision(17)
            << "{\"samples\":" << samples << ",\"nonfinite\":" << nonfinite
            << ",\"max_fk_ik_error_rad\":" << roundtrip
            << ",\"max_jacobian_finite_difference_error\":" << jacobian
            << ",\"max_internal_power_error\":" << power
            << ",\"max_abs_motor_position_rad\":" << motor_max
            << ",\"envelope_pitch_rad\":[-0.32,0],\"envelope_roll_rad\":[-0.04,0.04]"
            << ",\"hardware_mapping_tested\":false,\"hardware_safe\":false}\n";
  return (nonfinite || roundtrip > 1e-3 || jacobian > 1e-4 || power > 1e-9) ? 2 : 0;
}
