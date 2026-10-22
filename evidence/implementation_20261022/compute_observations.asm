5457f69723c3110f24890c667cb7aabef53aa64991f3152e80ced5e88f2f9dcb  /agibot/software/v0/bin/motion_control
00353ade09993ea04634cb46c51b64f5f7307f13d86f66276a5c62f5c3f2430c  /agibot/software/v0/share/robot_model/resource/urdf/raise_a2_p1d2_flagship/model.urdf
/usr/bin/gdb

/agibot/software/v0/bin/motion_control:     file format elf64-x86-64


Disassembly of section .text:

00000000004b21d0 <mc::runner::RlController::ComputeObservations()>:
  4b21d0:	f3 0f 1e fa          	endbr64 
  4b21d4:	55                   	push   %rbp
  4b21d5:	48 8d b7 d8 03 00 00 	lea    0x3d8(%rdi),%rsi
  4b21dc:	48 89 e5             	mov    %rsp,%rbp
  4b21df:	41 57                	push   %r15
  4b21e1:	41 56                	push   %r14
  4b21e3:	41 55                	push   %r13
  4b21e5:	41 54                	push   %r12
  4b21e7:	53                   	push   %rbx
  4b21e8:	48 89 fb             	mov    %rdi,%rbx
  4b21eb:	48 81 ec c8 00 00 00 	sub    $0xc8,%rsp
  4b21f2:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  4b21f9:	00 00 
  4b21fb:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  4b21ff:	31 c0                	xor    %eax,%eax
  4b2201:	e8 aa f1 ff ff       	call   4b13b0 <mc::runner::RlController::UpdateGait(Eigen::Matrix<double, 3, 1, 0, 3, 1> const&)>
  4b2206:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b220d:	41 80 bc 24 88 03 00 	cmpb   $0x0,0x388(%r12)
  4b2214:	00 00 
  4b2216:	0f 85 44 0d 00 00    	jne    4b2f60 <mc::runner::RlController::ComputeObservations()+0xd90>
  4b221c:	f2 0f 10 05 9c 8f ac 	movsd  0xac8f9c(%rip),%xmm0        # f7b1c0 <std::__detail::__from_chars_alnum_to_val_table<false>::value+0x140>
  4b2223:	00 
  4b2224:	f2 0f 59 43 70       	mulsd  0x70(%rbx),%xmm0
  4b2229:	45 31 f6             	xor    %r14d,%r14d
  4b222c:	4c 8d 7d 80          	lea    -0x80(%rbp),%r15
  4b2230:	e8 8b 1d c9 ff       	call   143fc0 <sin@plt>
  4b2235:	4c 8b ab 88 02 00 00 	mov    0x288(%rbx),%r13
  4b223c:	f2 41 0f 11 45 00    	movsd  %xmm0,0x0(%r13)
  4b2242:	f2 0f 10 05 76 8f ac 	movsd  0xac8f76(%rip),%xmm0        # f7b1c0 <std::__detail::__from_chars_alnum_to_val_table<false>::value+0x140>
  4b2249:	00 
  4b224a:	f2 0f 59 43 70       	mulsd  0x70(%rbx),%xmm0
  4b224f:	e8 0c 27 c9 ff       	call   144960 <cos@plt>
  4b2254:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b2258:	48 8d 7d a0          	lea    -0x60(%rbp),%rdi
  4b225c:	48 c7 85 40 ff ff ff 	movq   $0x5,-0xc0(%rbp)
  4b2263:	05 00 00 00 
  4b2267:	f2 41 0f 11 45 08    	movsd  %xmm0,0x8(%r13)
  4b226d:	f2 0f 10 83 d8 03 00 	movsd  0x3d8(%rbx),%xmm0
  4b2274:	00 
  4b2275:	f2 41 0f 59 84 24 a0 	mulsd  0x4a0(%r12),%xmm0
  4b227c:	04 00 00 
  4b227f:	8b 48 28             	mov    0x28(%rax),%ecx
  4b2282:	48 89 bd 30 ff ff ff 	mov    %rdi,-0xd0(%rbp)
  4b2289:	f2 41 0f 11 45 10    	movsd  %xmm0,0x10(%r13)
  4b228f:	f2 0f 10 83 e0 03 00 	movsd  0x3e0(%rbx),%xmm0
  4b2296:	00 
  4b2297:	f2 41 0f 59 84 24 a8 	mulsd  0x4a8(%r12),%xmm0
  4b229e:	04 00 00 
  4b22a1:	f2 41 0f 11 45 18    	movsd  %xmm0,0x18(%r13)
  4b22a7:	f2 0f 10 83 e8 03 00 	movsd  0x3e8(%rbx),%xmm0
  4b22ae:	00 
  4b22af:	f2 41 0f 59 84 24 b0 	mulsd  0x4b0(%r12),%xmm0
  4b22b6:	04 00 00 
  4b22b9:	f2 41 0f 11 45 20    	movsd  %xmm0,0x20(%r13)
  4b22bf:	85 c9                	test   %ecx,%ecx
  4b22c1:	0f 8e 37 0f 00 00    	jle    4b31fe <mc::runner::RlController::ComputeObservations()+0x102e>
  4b22c7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  4b22ce:	00 00 
  4b22d0:	4c 8b a5 30 ff ff ff 	mov    -0xd0(%rbp),%r12
  4b22d7:	4c 89 f6             	mov    %r14,%rsi
  4b22da:	48 c1 e6 05          	shl    $0x5,%rsi
  4b22de:	48 03 70 50          	add    0x50(%rax),%rsi
  4b22e2:	4c 89 e7             	mov    %r12,%rdi
  4b22e5:	e8 76 bc ec ff       	call   37df60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b22ea:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b22ee:	4c 89 e6             	mov    %r12,%rsi
  4b22f1:	48 8d b8 40 01 00 00 	lea    0x140(%rax),%rdi
  4b22f8:	e8 33 32 f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b22fd:	4c 63 28             	movslq (%rax),%r13
  4b2300:	48 8b 53 40          	mov    0x40(%rbx),%rdx
  4b2304:	4c 89 ff             	mov    %r15,%rdi
  4b2307:	4c 89 bd 10 ff ff ff 	mov    %r15,-0xf0(%rbp)
  4b230e:	48 8b 92 28 02 00 00 	mov    0x228(%rdx),%rdx
  4b2315:	4a 8d 04 ed 00 00 00 	lea    0x0(,%r13,8),%rax
  4b231c:	00 
  4b231d:	4c 29 e8             	sub    %r13,%rax
  4b2320:	48 8d 34 c2          	lea    (%rdx,%rax,8),%rsi
  4b2324:	e8 f7 6a fa ff       	call   458e20 <mc::data::AtomicData<Eigen::Matrix<double, -1, 1, 0, -1, 1>, void>::operator()() const>
  4b2329:	48 8b 83 e0 00 00 00 	mov    0xe0(%rbx),%rax
  4b2330:	4c 89 e6             	mov    %r12,%rsi
  4b2333:	49 c1 e5 04          	shl    $0x4,%r13
  4b2337:	4c 03 ab 18 01 00 00 	add    0x118(%rbx),%r13
  4b233e:	f2 0f 10 90 b8 04 00 	movsd  0x4b8(%rax),%xmm2
  4b2345:	00 
  4b2346:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b234a:	48 8d b8 20 02 00 00 	lea    0x220(%rax),%rdi
  4b2351:	f2 0f 11 95 48 ff ff 	movsd  %xmm2,-0xb8(%rbp)
  4b2358:	ff 
  4b2359:	e8 d2 31 f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b235e:	48 8b b3 88 02 00 00 	mov    0x288(%rbx),%rsi
  4b2365:	4c 63 00             	movslq (%rax),%r8
  4b2368:	4c 8b 65 80          	mov    -0x80(%rbp),%r12
  4b236c:	49 8b 7d 00          	mov    0x0(%r13),%rdi
  4b2370:	48 85 f6             	test   %rsi,%rsi
  4b2373:	0f 84 97 08 00 00    	je     4b2c10 <mc::runner::RlController::ComputeObservations()+0xa40>
  4b2379:	48 8b 85 40 ff ff ff 	mov    -0xc0(%rbp),%rax
  4b2380:	48 8d 34 c6          	lea    (%rsi,%rax,8),%rsi
  4b2384:	40 f6 c6 07          	test   $0x7,%sil
  4b2388:	0f 84 fa 07 00 00    	je     4b2b88 <mc::runner::RlController::ComputeObservations()+0x9b8>
  4b238e:	4c 89 c0             	mov    %r8,%rax
  4b2391:	4c 89 c2             	mov    %r8,%rdx
  4b2394:	4d 85 c0             	test   %r8,%r8
  4b2397:	7e 5f                	jle    4b23f8 <mc::runner::RlController::ComputeObservations()+0x228>
  4b2399:	31 c9                	xor    %ecx,%ecx
  4b239b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4b23a0:	f2 41 0f 10 04 cc    	movsd  (%r12,%rcx,8),%xmm0
  4b23a6:	f2 0f 5c 04 cf       	subsd  (%rdi,%rcx,8),%xmm0
  4b23ab:	f2 0f 59 85 48 ff ff 	mulsd  -0xb8(%rbp),%xmm0
  4b23b2:	ff 
  4b23b3:	f2 0f 11 04 ce       	movsd  %xmm0,(%rsi,%rcx,8)
  4b23b8:	48 83 c1 01          	add    $0x1,%rcx
  4b23bc:	48 39 d1             	cmp    %rdx,%rcx
  4b23bf:	75 df                	jne    4b23a0 <mc::runner::RlController::ComputeObservations()+0x1d0>
  4b23c1:	f2 0f 10 8d 48 ff ff 	movsd  -0xb8(%rbp),%xmm1
  4b23c8:	ff 
  4b23c9:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
  4b23cd:	48 39 d0             	cmp    %rdx,%rax
  4b23d0:	7e 26                	jle    4b23f8 <mc::runner::RlController::ComputeObservations()+0x228>
  4b23d2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b23d8:	66 41 0f 10 04 d4    	movupd (%r12,%rdx,8),%xmm0
  4b23de:	66 0f 10 2c d7       	movupd (%rdi,%rdx,8),%xmm5
  4b23e3:	66 0f 5c c5          	subpd  %xmm5,%xmm0
  4b23e7:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
  4b23eb:	0f 29 04 d6          	movaps %xmm0,(%rsi,%rdx,8)
  4b23ef:	48 83 c2 02          	add    $0x2,%rdx
  4b23f3:	48 39 d0             	cmp    %rdx,%rax
  4b23f6:	7f e0                	jg     4b23d8 <mc::runner::RlController::ComputeObservations()+0x208>
  4b23f8:	49 39 c0             	cmp    %rax,%r8
  4b23fb:	7e 24                	jle    4b2421 <mc::runner::RlController::ComputeObservations()+0x251>
  4b23fd:	0f 1f 00             	nopl   (%rax)
  4b2400:	f2 41 0f 10 04 c4    	movsd  (%r12,%rax,8),%xmm0
  4b2406:	f2 0f 5c 04 c7       	subsd  (%rdi,%rax,8),%xmm0
  4b240b:	f2 0f 59 85 48 ff ff 	mulsd  -0xb8(%rbp),%xmm0
  4b2412:	ff 
  4b2413:	f2 0f 11 04 c6       	movsd  %xmm0,(%rsi,%rax,8)
  4b2418:	48 83 c0 01          	add    $0x1,%rax
  4b241c:	49 39 c0             	cmp    %rax,%r8
  4b241f:	75 df                	jne    4b2400 <mc::runner::RlController::ComputeObservations()+0x230>
  4b2421:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b2425:	48 8b b5 30 ff ff ff 	mov    -0xd0(%rbp),%rsi
  4b242c:	48 8d b8 20 02 00 00 	lea    0x220(%rax),%rdi
  4b2433:	e8 f8 30 f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b2438:	4c 89 e7             	mov    %r12,%rdi
  4b243b:	48 63 00             	movslq (%rax),%rax
  4b243e:	48 01 85 40 ff ff ff 	add    %rax,-0xc0(%rbp)
  4b2445:	e8 96 87 33 00       	call   7eabe0 <free>
  4b244a:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
  4b244e:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  4b2452:	48 89 85 18 ff ff ff 	mov    %rax,-0xe8(%rbp)
  4b2459:	48 39 c7             	cmp    %rax,%rdi
  4b245c:	74 0d                	je     4b246b <mc::runner::RlController::ComputeObservations()+0x29b>
  4b245e:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  4b2462:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4b2466:	e8 25 17 c9 ff       	call   143b90 <operator delete(void*, unsigned long)@plt>
  4b246b:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b246f:	49 83 c6 01          	add    $0x1,%r14
  4b2473:	8b 50 28             	mov    0x28(%rax),%edx
  4b2476:	44 39 f2             	cmp    %r14d,%edx
  4b2479:	0f 8f 51 fe ff ff    	jg     4b22d0 <mc::runner::RlController::ComputeObservations()+0x100>
  4b247f:	85 d2                	test   %edx,%edx
  4b2481:	0f 8e 12 03 00 00    	jle    4b2799 <mc::runner::RlController::ComputeObservations()+0x5c9>
  4b2487:	48 c7 85 48 ff ff ff 	movq   $0x0,-0xb8(%rbp)
  4b248e:	00 00 00 00 
  4b2492:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b2498:	4c 8b bd 30 ff ff ff 	mov    -0xd0(%rbp),%r15
  4b249f:	48 8b b5 48 ff ff ff 	mov    -0xb8(%rbp),%rsi
  4b24a6:	4c 89 ff             	mov    %r15,%rdi
  4b24a9:	48 c1 e6 05          	shl    $0x5,%rsi
  4b24ad:	48 03 70 50          	add    0x50(%rax),%rsi
  4b24b1:	e8 aa ba ec ff       	call   37df60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b24b6:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b24ba:	4c 89 fe             	mov    %r15,%rsi
  4b24bd:	48 8d b8 40 01 00 00 	lea    0x140(%rax),%rdi
  4b24c4:	e8 67 30 f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b24c9:	4c 63 28             	movslq (%rax),%r13
  4b24cc:	48 8b 53 40          	mov    0x40(%rbx),%rdx
  4b24d0:	4a 8d 04 ed 00 00 00 	lea    0x0(,%r13,8),%rax
  4b24d7:	00 
  4b24d8:	48 8b 92 40 02 00 00 	mov    0x240(%rdx),%rdx
  4b24df:	4c 29 e8             	sub    %r13,%rax
  4b24e2:	4c 8d 24 c2          	lea    (%rdx,%rax,8),%r12
  4b24e6:	4c 89 e7             	mov    %r12,%rdi
  4b24e9:	e8 92 15 c9 ff       	call   143a80 <pthread_mutex_lock@plt>
  4b24ee:	85 c0                	test   %eax,%eax
  4b24f0:	0f 85 54 0d 00 00    	jne    4b324a <mc::runner::RlController::ComputeObservations()+0x107a>
  4b24f6:	49 8b 44 24 30       	mov    0x30(%r12),%rax
  4b24fb:	48 89 85 20 ff ff ff 	mov    %rax,-0xe0(%rbp)
  4b2502:	48 85 c0             	test   %rax,%rax
  4b2505:	0f 84 f5 06 00 00    	je     4b2c00 <mc::runner::RlController::ComputeObservations()+0xa30>
  4b250b:	48 bf ff ff ff ff ff 	movabs $0x1fffffffffffffff,%rdi
  4b2512:	ff ff 1f 
  4b2515:	48 39 c7             	cmp    %rax,%rdi
  4b2518:	0f 82 aa d7 ca ff    	jb     15fcc8 <mc::runner::RlController::ComputeObservations() [clone .cold]>
  4b251e:	48 8b 85 20 ff ff ff 	mov    -0xe0(%rbp),%rax
  4b2525:	4c 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%r15
  4b252c:	00 
  4b252d:	4c 89 ff             	mov    %r15,%rdi
  4b2530:	e8 8b 86 33 00       	call   7eabc0 <__TBB_malloc_proxy>
  4b2535:	49 89 c6             	mov    %rax,%r14
  4b2538:	48 85 c0             	test   %rax,%rax
  4b253b:	0f 84 e3 d7 ca ff    	je     15fd24 <mc::runner::RlController::ComputeObservations() [clone .cold]+0x5c>
  4b2541:	49 8b 74 24 28       	mov    0x28(%r12),%rsi
  4b2546:	4c 89 fa             	mov    %r15,%rdx
  4b2549:	48 89 c7             	mov    %rax,%rdi
  4b254c:	e8 9f 2a c9 ff       	call   144ff0 <memcpy@plt>
  4b2551:	4c 89 e7             	mov    %r12,%rdi
  4b2554:	49 c1 e5 04          	shl    $0x4,%r13
  4b2558:	e8 03 15 c9 ff       	call   143a60 <pthread_mutex_unlock@plt>
  4b255d:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b2561:	4c 8b a3 48 01 00 00 	mov    0x148(%rbx),%r12
  4b2568:	4c 89 ad 28 ff ff ff 	mov    %r13,-0xd8(%rbp)
  4b256f:	48 8b b5 30 ff ff ff 	mov    -0xd0(%rbp),%rsi
  4b2576:	48 8d b8 20 02 00 00 	lea    0x220(%rax),%rdi
  4b257d:	4d 01 ec             	add    %r13,%r12
  4b2580:	e8 ab 2f f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b2585:	4c 8b bd 28 ff ff ff 	mov    -0xd8(%rbp),%r15
  4b258c:	4c 03 bb d0 01 00 00 	add    0x1d0(%rbx),%r15
  4b2593:	4d 8b 2c 24          	mov    (%r12),%r13
  4b2597:	49 8b 77 08          	mov    0x8(%r15),%rsi
  4b259b:	4d 8b 27             	mov    (%r15),%r12
  4b259e:	48 8b 85 20 ff ff ff 	mov    -0xe0(%rbp),%rax
  4b25a5:	4c 89 e1             	mov    %r12,%rcx
  4b25a8:	48 39 f0             	cmp    %rsi,%rax
  4b25ab:	74 17                	je     4b25c4 <mc::runner::RlController::ComputeObservations()+0x3f4>
  4b25ad:	ba 01 00 00 00       	mov    $0x1,%edx
  4b25b2:	48 89 c6             	mov    %rax,%rsi
  4b25b5:	4c 89 ff             	mov    %r15,%rdi
  4b25b8:	e8 73 81 fa ff       	call   45a730 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::resize(long, long)>
  4b25bd:	49 8b 0f             	mov    (%r15),%rcx
  4b25c0:	49 8b 77 08          	mov    0x8(%r15),%rsi
  4b25c4:	48 89 f0             	mov    %rsi,%rax
  4b25c7:	31 d2                	xor    %edx,%edx
  4b25c9:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b25cd:	48 01 f0             	add    %rsi,%rax
  4b25d0:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b25d4:	7e 45                	jle    4b261b <mc::runner::RlController::ComputeObservations()+0x44b>
  4b25d6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4b25dd:	00 00 00 
  4b25e0:	f2 0f 10 1d e0 36 ac 	movsd  0xac36e0(%rip),%xmm3        # f75cc8 <typeinfo name for std::_Sp_counted_ptr_inplace<mc::parameter::Odometry, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>+0x1a8>
  4b25e7:	00 
  4b25e8:	66 41 0f 28 4c d5 00 	movapd 0x0(%r13,%rdx,8),%xmm1
  4b25ef:	66 41 0f 59 0c d6    	mulpd  (%r14,%rdx,8),%xmm1
  4b25f5:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
  4b25f9:	66 0f 28 c3          	movapd %xmm3,%xmm0
  4b25fd:	66 41 0f 5c 44 d5 00 	subpd  0x0(%r13,%rdx,8),%xmm0
  4b2604:	66 41 0f 59 04 d4    	mulpd  (%r12,%rdx,8),%xmm0
  4b260a:	66 0f 58 c1          	addpd  %xmm1,%xmm0
  4b260e:	0f 29 04 d1          	movaps %xmm0,(%rcx,%rdx,8)
  4b2612:	48 83 c2 02          	add    $0x2,%rdx
  4b2616:	48 39 d0             	cmp    %rdx,%rax
  4b2619:	7f c5                	jg     4b25e0 <mc::runner::RlController::ComputeObservations()+0x410>
  4b261b:	48 39 f0             	cmp    %rsi,%rax
  4b261e:	7d 31                	jge    4b2651 <mc::runner::RlController::ComputeObservations()+0x481>
  4b2620:	f2 41 0f 10 4c c5 00 	movsd  0x0(%r13,%rax,8),%xmm1
  4b2627:	f2 0f 10 05 99 36 ac 	movsd  0xac3699(%rip),%xmm0        # f75cc8 <typeinfo name for std::_Sp_counted_ptr_inplace<mc::parameter::Odometry, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>+0x1a8>
  4b262e:	00 
  4b262f:	f2 0f 5c c1          	subsd  %xmm1,%xmm0
  4b2633:	f2 41 0f 59 0c c6    	mulsd  (%r14,%rax,8),%xmm1
  4b2639:	f2 41 0f 59 04 c4    	mulsd  (%r12,%rax,8),%xmm0
  4b263f:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
  4b2643:	f2 0f 11 04 c1       	movsd  %xmm0,(%rcx,%rax,8)
  4b2648:	48 83 c0 01          	add    $0x1,%rax
  4b264c:	48 39 f0             	cmp    %rsi,%rax
  4b264f:	75 cf                	jne    4b2620 <mc::runner::RlController::ComputeObservations()+0x450>
  4b2651:	48 8b 83 e0 00 00 00 	mov    0xe0(%rbx),%rax
  4b2658:	48 8b b5 30 ff ff ff 	mov    -0xd0(%rbp),%rsi
  4b265f:	4c 8b a5 28 ff ff ff 	mov    -0xd8(%rbp),%r12
  4b2666:	4c 03 a3 d0 01 00 00 	add    0x1d0(%rbx),%r12
  4b266d:	4c 8b a8 c0 04 00 00 	mov    0x4c0(%rax),%r13
  4b2674:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b2678:	48 8d b8 20 02 00 00 	lea    0x220(%rax),%rdi
  4b267f:	e8 ac 2e f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b2684:	48 8b 8b 88 02 00 00 	mov    0x288(%rbx),%rcx
  4b268b:	48 63 38             	movslq (%rax),%rdi
  4b268e:	49 8b 34 24          	mov    (%r12),%rsi
  4b2692:	48 85 c9             	test   %rcx,%rcx
  4b2695:	0f 84 9d 05 00 00    	je     4b2c38 <mc::runner::RlController::ComputeObservations()+0xa68>
  4b269b:	48 8b 85 40 ff ff ff 	mov    -0xc0(%rbp),%rax
  4b26a2:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  4b26a6:	f6 c1 07             	test   $0x7,%cl
  4b26a9:	0f 84 11 05 00 00    	je     4b2bc0 <mc::runner::RlController::ComputeObservations()+0x9f0>
  4b26af:	48 89 f8             	mov    %rdi,%rax
  4b26b2:	48 89 fa             	mov    %rdi,%rdx
  4b26b5:	48 85 ff             	test   %rdi,%rdi
  4b26b8:	7e 7d                	jle    4b2737 <mc::runner::RlController::ComputeObservations()+0x567>
  4b26ba:	45 31 c0             	xor    %r8d,%r8d
  4b26bd:	66 49 0f 6e cd       	movq   %r13,%xmm1
  4b26c2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b26c8:	f2 42 0f 10 04 c6    	movsd  (%rsi,%r8,8),%xmm0
  4b26ce:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
  4b26d2:	f2 42 0f 11 04 c1    	movsd  %xmm0,(%rcx,%r8,8)
  4b26d8:	49 83 c0 01          	add    $0x1,%r8
  4b26dc:	4c 39 c2             	cmp    %r8,%rdx
  4b26df:	75 e7                	jne    4b26c8 <mc::runner::RlController::ComputeObservations()+0x4f8>
  4b26e1:	66 49 0f 7e cd       	movq   %xmm1,%r13
  4b26e6:	66 49 0f 6e cd       	movq   %r13,%xmm1
  4b26eb:	66 0f 14 c9          	unpcklpd %xmm1,%xmm1
  4b26ef:	48 39 d0             	cmp    %rdx,%rax
  4b26f2:	7e 1a                	jle    4b270e <mc::runner::RlController::ComputeObservations()+0x53e>
  4b26f4:	0f 1f 40 00          	nopl   0x0(%rax)
  4b26f8:	66 0f 10 04 d6       	movupd (%rsi,%rdx,8),%xmm0
  4b26fd:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
  4b2701:	0f 29 04 d1          	movaps %xmm0,(%rcx,%rdx,8)
  4b2705:	48 83 c2 02          	add    $0x2,%rdx
  4b2709:	48 39 c2             	cmp    %rax,%rdx
  4b270c:	7c ea                	jl     4b26f8 <mc::runner::RlController::ComputeObservations()+0x528>
  4b270e:	66 49 0f 6e cd       	movq   %r13,%xmm1
  4b2713:	48 39 c7             	cmp    %rax,%rdi
  4b2716:	7e 1f                	jle    4b2737 <mc::runner::RlController::ComputeObservations()+0x567>
  4b2718:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b271f:	00 
  4b2720:	f2 0f 10 04 c6       	movsd  (%rsi,%rax,8),%xmm0
  4b2725:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
  4b2729:	f2 0f 11 04 c1       	movsd  %xmm0,(%rcx,%rax,8)
  4b272e:	48 83 c0 01          	add    $0x1,%rax
  4b2732:	48 39 c7             	cmp    %rax,%rdi
  4b2735:	75 e9                	jne    4b2720 <mc::runner::RlController::ComputeObservations()+0x550>
  4b2737:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b273b:	48 8b b5 30 ff ff ff 	mov    -0xd0(%rbp),%rsi
  4b2742:	48 8d b8 20 02 00 00 	lea    0x220(%rax),%rdi
  4b2749:	e8 e2 2d f4 ff       	call   3f5530 <std::__detail::_Map_base<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int>, std::allocator<std::pair<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const, int> >, std::__detail::_Select1st, std::equal_to<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::hash<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<true, false, true>, true>::operator[](std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
  4b274e:	4c 89 f7             	mov    %r14,%rdi
  4b2751:	48 63 00             	movslq (%rax),%rax
  4b2754:	48 01 85 40 ff ff ff 	add    %rax,-0xc0(%rbp)
  4b275b:	e8 80 84 33 00       	call   7eabe0 <free>
  4b2760:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
  4b2764:	48 8b 85 18 ff ff ff 	mov    -0xe8(%rbp),%rax
  4b276b:	48 39 c7             	cmp    %rax,%rdi
  4b276e:	74 0d                	je     4b277d <mc::runner::RlController::ComputeObservations()+0x5ad>
  4b2770:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  4b2774:	48 8d 70 01          	lea    0x1(%rax),%rsi
  4b2778:	e8 13 14 c9 ff       	call   143b90 <operator delete(void*, unsigned long)@plt>
  4b277d:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b2781:	48 83 85 48 ff ff ff 	addq   $0x1,-0xb8(%rbp)
  4b2788:	01 
  4b2789:	48 8b bd 48 ff ff ff 	mov    -0xb8(%rbp),%rdi
  4b2790:	39 78 28             	cmp    %edi,0x28(%rax)
  4b2793:	0f 8f ff fc ff ff    	jg     4b2498 <mc::runner::RlController::ComputeObservations()+0x2c8>
  4b2799:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b27a0:	4c 8b ab 88 02 00 00 	mov    0x288(%rbx),%r13
  4b27a7:	48 8d 83 88 02 00 00 	lea    0x288(%rbx),%rax
  4b27ae:	48 89 85 48 ff ff ff 	mov    %rax,-0xb8(%rbp)
  4b27b5:	48 8b b3 b0 02 00 00 	mov    0x2b0(%rbx),%rsi
  4b27bc:	f2 41 0f 2c bc 24 18 	cvttsd2si 0x318(%r12),%edi
  4b27c3:	03 00 00 
  4b27c6:	48 63 ff             	movslq %edi,%rdi
  4b27c9:	4d 85 ed             	test   %r13,%r13
  4b27cc:	0f 84 07 0a 00 00    	je     4b31d9 <mc::runner::RlController::ComputeObservations()+0x1009>
  4b27d2:	48 8b 85 40 ff ff ff 	mov    -0xc0(%rbp),%rax
  4b27d9:	48 89 fa             	mov    %rdi,%rdx
  4b27dc:	4d 8d 6c c5 00       	lea    0x0(%r13,%rax,8),%r13
  4b27e1:	48 89 f8             	mov    %rdi,%rax
  4b27e4:	41 f6 c5 07          	test   $0x7,%r13b
  4b27e8:	75 28                	jne    4b2812 <mc::runner::RlController::ComputeObservations()+0x642>
  4b27ea:	4c 89 ea             	mov    %r13,%rdx
  4b27ed:	49 89 f8             	mov    %rdi,%r8
  4b27f0:	48 c1 ea 03          	shr    $0x3,%rdx
  4b27f4:	83 e2 01             	and    $0x1,%edx
  4b27f7:	48 39 fa             	cmp    %rdi,%rdx
  4b27fa:	48 0f 4f d7          	cmovg  %rdi,%rdx
  4b27fe:	49 29 d0             	sub    %rdx,%r8
  4b2801:	4c 89 c0             	mov    %r8,%rax
  4b2804:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2808:	4c 01 c0             	add    %r8,%rax
  4b280b:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b280f:	48 01 d0             	add    %rdx,%rax
  4b2812:	45 31 c0             	xor    %r8d,%r8d
  4b2815:	48 85 d2             	test   %rdx,%rdx
  4b2818:	7e 1c                	jle    4b2836 <mc::runner::RlController::ComputeObservations()+0x666>
  4b281a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b2820:	f2 42 0f 10 04 c6    	movsd  (%rsi,%r8,8),%xmm0
  4b2826:	f2 43 0f 11 44 c5 00 	movsd  %xmm0,0x0(%r13,%r8,8)
  4b282d:	49 83 c0 01          	add    $0x1,%r8
  4b2831:	4c 39 c2             	cmp    %r8,%rdx
  4b2834:	75 ea                	jne    4b2820 <mc::runner::RlController::ComputeObservations()+0x650>
  4b2836:	48 39 c2             	cmp    %rax,%rdx
  4b2839:	7d 20                	jge    4b285b <mc::runner::RlController::ComputeObservations()+0x68b>
  4b283b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4b2840:	66 0f 10 14 d6       	movupd (%rsi,%rdx,8),%xmm2
  4b2845:	41 0f 29 54 d5 00    	movaps %xmm2,0x0(%r13,%rdx,8)
  4b284b:	48 83 c2 02          	add    $0x2,%rdx
  4b284f:	48 39 c2             	cmp    %rax,%rdx
  4b2852:	7c ec                	jl     4b2840 <mc::runner::RlController::ComputeObservations()+0x670>
  4b2854:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b285b:	48 39 f8             	cmp    %rdi,%rax
  4b285e:	7d 15                	jge    4b2875 <mc::runner::RlController::ComputeObservations()+0x6a5>
  4b2860:	f2 0f 10 04 c6       	movsd  (%rsi,%rax,8),%xmm0
  4b2865:	f2 41 0f 11 44 c5 00 	movsd  %xmm0,0x0(%r13,%rax,8)
  4b286c:	48 83 c0 01          	add    $0x1,%rax
  4b2870:	48 39 f8             	cmp    %rdi,%rax
  4b2873:	75 eb                	jne    4b2860 <mc::runner::RlController::ComputeObservations()+0x690>
  4b2875:	f2 45 0f 2c b4 24 18 	cvttsd2si 0x318(%r12),%r14d
  4b287c:	03 00 00 
  4b287f:	4c 8b 7b 40          	mov    0x40(%rbx),%r15
  4b2883:	48 8b 85 40 ff ff ff 	mov    -0xc0(%rbp),%rax
  4b288a:	49 8d bf b0 02 00 00 	lea    0x2b0(%r15),%rdi
  4b2891:	48 89 bd 30 ff ff ff 	mov    %rdi,-0xd0(%rbp)
  4b2898:	4d 63 f6             	movslq %r14d,%r14
  4b289b:	49 01 c6             	add    %rax,%r14
  4b289e:	e8 5d 65 ef ff       	call   3a8e00 <std::mutex::lock()>
  4b28a3:	49 8b 87 e8 02 00 00 	mov    0x2e8(%r15),%rax
  4b28aa:	f3 41 0f 6f af d8 02 	movdqu 0x2d8(%r15),%xmm5
  4b28b1:	00 00 
  4b28b3:	48 8b bd 30 ff ff ff 	mov    -0xd0(%rbp),%rdi
  4b28ba:	48 89 45 90          	mov    %rax,-0x70(%rbp)
  4b28be:	0f 29 6d 80          	movaps %xmm5,-0x80(%rbp)
  4b28c2:	e8 99 11 c9 ff       	call   143a60 <pthread_mutex_unlock@plt>
  4b28c7:	48 8b 93 88 02 00 00 	mov    0x288(%rbx),%rdx
  4b28ce:	f2 41 0f 10 8c 24 b0 	movsd  0x4b0(%r12),%xmm1
  4b28d5:	04 00 00 
  4b28d8:	48 85 d2             	test   %rdx,%rdx
  4b28db:	0f 84 4b 09 00 00    	je     4b322c <mc::runner::RlController::ComputeObservations()+0x105c>
  4b28e1:	4a 8d 14 f2          	lea    (%rdx,%r14,8),%rdx
  4b28e5:	b9 03 00 00 00       	mov    $0x3,%ecx
  4b28ea:	f6 c2 07             	test   $0x7,%dl
  4b28ed:	0f 84 1b 06 00 00    	je     4b2f0e <mc::runner::RlController::ComputeObservations()+0xd3e>
  4b28f3:	48 8b b5 10 ff ff ff 	mov    -0xf0(%rbp),%rsi
  4b28fa:	31 c0                	xor    %eax,%eax
  4b28fc:	0f 1f 40 00          	nopl   0x0(%rax)
  4b2900:	f2 0f 10 04 c6       	movsd  (%rsi,%rax,8),%xmm0
  4b2905:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
  4b2909:	f2 0f 11 04 c2       	movsd  %xmm0,(%rdx,%rax,8)
  4b290e:	48 83 c0 01          	add    $0x1,%rax
  4b2912:	48 39 c1             	cmp    %rax,%rcx
  4b2915:	75 e9                	jne    4b2900 <mc::runner::RlController::ComputeObservations()+0x730>
  4b2917:	be 03 00 00 00       	mov    $0x3,%esi
  4b291c:	b8 01 00 00 00       	mov    $0x1,%eax
  4b2921:	48 83 f9 03          	cmp    $0x3,%rcx
  4b2925:	74 49                	je     4b2970 <mc::runner::RlController::ComputeObservations()+0x7a0>
  4b2927:	48 8b bd 10 ff ff ff 	mov    -0xf0(%rbp),%rdi
  4b292e:	66 0f 28 c1          	movapd %xmm1,%xmm0
  4b2932:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
  4b2936:	66 0f 10 34 c7       	movupd (%rdi,%rax,8),%xmm6
  4b293b:	66 0f 28 d6          	movapd %xmm6,%xmm2
  4b293f:	0f 29 b5 30 ff ff ff 	movaps %xmm6,-0xd0(%rbp)
  4b2946:	66 0f 59 d0          	mulpd  %xmm0,%xmm2
  4b294a:	0f 29 14 c2          	movaps %xmm2,(%rdx,%rax,8)
  4b294e:	48 83 c0 02          	add    $0x2,%rax
  4b2952:	48 39 c6             	cmp    %rax,%rsi
  4b2955:	7e 09                	jle    4b2960 <mc::runner::RlController::ComputeObservations()+0x790>
  4b2957:	66 0f 59 45 90       	mulpd  -0x70(%rbp),%xmm0
  4b295c:	0f 29 42 10          	movaps %xmm0,0x10(%rdx)
  4b2960:	48 83 fe 02          	cmp    $0x2,%rsi
  4b2964:	75 0a                	jne    4b2970 <mc::runner::RlController::ComputeObservations()+0x7a0>
  4b2966:	f2 0f 59 4d 90       	mulsd  -0x70(%rbp),%xmm1
  4b296b:	f2 0f 11 4a 10       	movsd  %xmm1,0x10(%rdx)
  4b2970:	4d 8d 66 03          	lea    0x3(%r14),%r12
  4b2974:	4c 8b 73 40          	mov    0x40(%rbx),%r14
  4b2978:	4d 8d be f0 02 00 00 	lea    0x2f0(%r14),%r15
  4b297f:	4c 89 ff             	mov    %r15,%rdi
  4b2982:	e8 79 64 ef ff       	call   3a8e00 <std::mutex::lock()>
  4b2987:	4c 89 ff             	mov    %r15,%rdi
  4b298a:	66 41 0f 6f b6 20 03 	movdqa 0x320(%r14),%xmm6
  4b2991:	00 00 
  4b2993:	66 41 0f 6f ae 30 03 	movdqa 0x330(%r14),%xmm5
  4b299a:	00 00 
  4b299c:	0f 29 75 80          	movaps %xmm6,-0x80(%rbp)
  4b29a0:	0f 29 6d 90          	movaps %xmm5,-0x70(%rbp)
  4b29a4:	e8 b7 10 c9 ff       	call   143a60 <pthread_mutex_unlock@plt>
  4b29a9:	48 8b b5 10 ff ff ff 	mov    -0xf0(%rbp),%rsi
  4b29b0:	48 8d bd 60 ff ff ff 	lea    -0xa0(%rbp),%rdi
  4b29b7:	e8 64 25 ff ff       	call   4a4f20 <Eigen::Matrix<Eigen::Matrix<double, 4, 1, 0, 4, 1>::Scalar, 3, 1, 0, 3, 1> mc::data::math::quatToRPY<Eigen::Matrix<double, 4, 1, 0, 4, 1> >(Eigen::MatrixBase<Eigen::Matrix<double, 4, 1, 0, 4, 1> > const&)>
  4b29bc:	48 8b 93 e0 00 00 00 	mov    0xe0(%rbx),%rdx
  4b29c3:	48 8b 83 88 02 00 00 	mov    0x288(%rbx),%rax
  4b29ca:	f2 0f 10 82 c8 04 00 	movsd  0x4c8(%rdx),%xmm0
  4b29d1:	00 
  4b29d2:	48 85 c0             	test   %rax,%rax
  4b29d5:	0f 84 8c 01 00 00    	je     4b2b67 <mc::runner::RlController::ComputeObservations()+0x997>
  4b29db:	4a 8d 04 e0          	lea    (%rax,%r12,8),%rax
  4b29df:	a8 07                	test   $0x7,%al
  4b29e1:	0f 84 78 01 00 00    	je     4b2b5f <mc::runner::RlController::ComputeObservations()+0x98f>
  4b29e7:	f2 0f 10 8d 60 ff ff 	movsd  -0xa0(%rbp),%xmm1
  4b29ee:	ff 
  4b29ef:	f2 0f 59 c8          	mulsd  %xmm0,%xmm1
  4b29f3:	f2 0f 59 85 68 ff ff 	mulsd  -0x98(%rbp),%xmm0
  4b29fa:	ff 
  4b29fb:	f2 0f 11 08          	movsd  %xmm1,(%rax)
  4b29ff:	f2 0f 11 40 08       	movsd  %xmm0,0x8(%rax)
  4b2a04:	f2 0f 10 8a d8 04 00 	movsd  0x4d8(%rdx),%xmm1
  4b2a0b:	00 
  4b2a0c:	48 8b bd 48 ff ff ff 	mov    -0xb8(%rbp),%rdi
  4b2a13:	66 0f 28 c1          	movapd %xmm1,%xmm0
  4b2a17:	66 0f 57 05 61 0f ac 	xorpd  0xac0f61(%rip),%xmm0        # f73980 <typeinfo name for std::_Sp_counted_ptr_inplace<mc::runner::StandUpPlanner, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>+0x60>
  4b2a1e:	00 
  4b2a1f:	e8 dc 62 ff ff       	call   4a8d00 <mc::runner::(anonymous namespace)::clamp(Eigen::Matrix<double, -1, 1, 0, -1, 1>&, double, double)>
  4b2a24:	80 7b 5a 00          	cmpb   $0x0,0x5a(%rbx)
  4b2a28:	0f 84 2f 02 00 00    	je     4b2c5d <mc::runner::RlController::ComputeObservations()+0xa8d>
  4b2a2e:	80 7b 58 00          	cmpb   $0x0,0x58(%rbx)
  4b2a32:	c6 43 5a 00          	movb   $0x0,0x5a(%rbx)
  4b2a36:	0f 85 38 05 00 00    	jne    4b2f74 <mc::runner::RlController::ComputeObservations()+0xda4>
  4b2a3c:	48 8b 83 88 02 00 00 	mov    0x288(%rbx),%rax
  4b2a43:	48 8d b8 f0 00 00 00 	lea    0xf0(%rax),%rdi
  4b2a4a:	48 c7 80 e8 00 00 00 	movq   $0x0,0xe8(%rax)
  4b2a51:	00 00 00 00 
  4b2a55:	48 c7 80 40 01 00 00 	movq   $0x0,0x140(%rax)
  4b2a5c:	00 00 00 00 
  4b2a60:	48 83 e7 f8          	and    $0xfffffffffffffff8,%rdi
  4b2a64:	29 f8                	sub    %edi,%eax
  4b2a66:	8d 88 48 01 00 00    	lea    0x148(%rax),%ecx
  4b2a6c:	31 c0                	xor    %eax,%eax
  4b2a6e:	c1 e9 03             	shr    $0x3,%ecx
  4b2a71:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  4b2a74:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b2a7b:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4b2a7f:	45 31 c0             	xor    %r8d,%r8d
  4b2a82:	f2 41 0f 10 8c 24 10 	movsd  0x310(%r12),%xmm1
  4b2a89:	03 00 00 
  4b2a8c:	66 0f 2f c8          	comisd %xmm0,%xmm1
  4b2a90:	0f 86 c7 02 00 00    	jbe    4b2d5d <mc::runner::RlController::ComputeObservations()+0xb8d>
  4b2a96:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4b2a9d:	00 00 00 
  4b2aa0:	48 8b bb a0 02 00 00 	mov    0x2a0(%rbx),%rdi
  4b2aa7:	48 8b 8b 98 02 00 00 	mov    0x298(%rbx),%rcx
  4b2aae:	4c 89 c0             	mov    %r8,%rax
  4b2ab1:	48 8b b3 88 02 00 00 	mov    0x288(%rbx),%rsi
  4b2ab8:	48 0f af c7          	imul   %rdi,%rax
  4b2abc:	48 85 c9             	test   %rcx,%rcx
  4b2abf:	0f 84 24 04 00 00    	je     4b2ee9 <mc::runner::RlController::ComputeObservations()+0xd19>
  4b2ac5:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  4b2ac9:	f6 c1 07             	test   $0x7,%cl
  4b2acc:	0f 84 d6 03 00 00    	je     4b2ea8 <mc::runner::RlController::ComputeObservations()+0xcd8>
  4b2ad2:	48 89 fa             	mov    %rdi,%rdx
  4b2ad5:	48 89 f8             	mov    %rdi,%rax
  4b2ad8:	48 85 ff             	test   %rdi,%rdi
  4b2adb:	7e 56                	jle    4b2b33 <mc::runner::RlController::ComputeObservations()+0x963>
  4b2add:	45 31 c9             	xor    %r9d,%r9d
  4b2ae0:	f2 42 0f 10 04 ce    	movsd  (%rsi,%r9,8),%xmm0
  4b2ae6:	f2 42 0f 11 04 c9    	movsd  %xmm0,(%rcx,%r9,8)
  4b2aec:	49 83 c1 01          	add    $0x1,%r9
  4b2af0:	4c 39 ca             	cmp    %r9,%rdx
  4b2af3:	75 eb                	jne    4b2ae0 <mc::runner::RlController::ComputeObservations()+0x910>
  4b2af5:	48 39 c2             	cmp    %rax,%rdx
  4b2af8:	7d 1f                	jge    4b2b19 <mc::runner::RlController::ComputeObservations()+0x949>
  4b2afa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b2b00:	66 0f 10 14 d6       	movupd (%rsi,%rdx,8),%xmm2
  4b2b05:	0f 29 14 d1          	movaps %xmm2,(%rcx,%rdx,8)
  4b2b09:	48 83 c2 02          	add    $0x2,%rdx
  4b2b0d:	48 39 c2             	cmp    %rax,%rdx
  4b2b10:	7c ee                	jl     4b2b00 <mc::runner::RlController::ComputeObservations()+0x930>
  4b2b12:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b2b19:	48 39 c7             	cmp    %rax,%rdi
  4b2b1c:	7e 15                	jle    4b2b33 <mc::runner::RlController::ComputeObservations()+0x963>
  4b2b1e:	66 90                	xchg   %ax,%ax
  4b2b20:	f2 0f 10 04 c6       	movsd  (%rsi,%rax,8),%xmm0
  4b2b25:	f2 0f 11 04 c1       	movsd  %xmm0,(%rcx,%rax,8)
  4b2b2a:	48 83 c0 01          	add    $0x1,%rax
  4b2b2e:	48 39 c7             	cmp    %rax,%rdi
  4b2b31:	75 ed                	jne    4b2b20 <mc::runner::RlController::ComputeObservations()+0x950>
  4b2b33:	f2 41 0f 10 8c 24 10 	movsd  0x310(%r12),%xmm1
  4b2b3a:	03 00 00 
  4b2b3d:	49 83 c0 01          	add    $0x1,%r8
  4b2b41:	0f 88 39 03 00 00    	js     4b2e80 <mc::runner::RlController::ComputeObservations()+0xcb0>
  4b2b47:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4b2b4b:	f2 49 0f 2a c0       	cvtsi2sd %r8,%xmm0
  4b2b50:	66 0f 2f c8          	comisd %xmm0,%xmm1
  4b2b54:	0f 87 46 ff ff ff    	ja     4b2aa0 <mc::runner::RlController::ComputeObservations()+0x8d0>
  4b2b5a:	e9 0f 01 00 00       	jmp    4b2c6e <mc::runner::RlController::ComputeObservations()+0xa9e>
  4b2b5f:	a8 08                	test   $0x8,%al
  4b2b61:	0f 85 80 fe ff ff    	jne    4b29e7 <mc::runner::RlController::ComputeObservations()+0x817>
  4b2b67:	66 0f 14 c0          	unpcklpd %xmm0,%xmm0
  4b2b6b:	66 0f 59 85 60 ff ff 	mulpd  -0xa0(%rbp),%xmm0
  4b2b72:	ff 
  4b2b73:	0f 29 00             	movaps %xmm0,(%rax)
  4b2b76:	48 8b 93 e0 00 00 00 	mov    0xe0(%rbx),%rdx
  4b2b7d:	e9 82 fe ff ff       	jmp    4b2a04 <mc::runner::RlController::ComputeObservations()+0x834>
  4b2b82:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b2b88:	48 89 f2             	mov    %rsi,%rdx
  4b2b8b:	4c 89 c1             	mov    %r8,%rcx
  4b2b8e:	48 c1 ea 03          	shr    $0x3,%rdx
  4b2b92:	83 e2 01             	and    $0x1,%edx
  4b2b95:	4c 39 c2             	cmp    %r8,%rdx
  4b2b98:	49 0f 4f d0          	cmovg  %r8,%rdx
  4b2b9c:	48 29 d1             	sub    %rdx,%rcx
  4b2b9f:	48 89 c8             	mov    %rcx,%rax
  4b2ba2:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2ba6:	48 01 c8             	add    %rcx,%rax
  4b2ba9:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2bad:	48 01 d0             	add    %rdx,%rax
  4b2bb0:	48 83 fa 01          	cmp    $0x1,%rdx
  4b2bb4:	0f 84 df f7 ff ff    	je     4b2399 <mc::runner::RlController::ComputeObservations()+0x1c9>
  4b2bba:	e9 02 f8 ff ff       	jmp    4b23c1 <mc::runner::RlController::ComputeObservations()+0x1f1>
  4b2bbf:	90                   	nop
  4b2bc0:	48 89 ca             	mov    %rcx,%rdx
  4b2bc3:	49 89 f8             	mov    %rdi,%r8
  4b2bc6:	48 c1 ea 03          	shr    $0x3,%rdx
  4b2bca:	83 e2 01             	and    $0x1,%edx
  4b2bcd:	48 39 fa             	cmp    %rdi,%rdx
  4b2bd0:	48 0f 4f d7          	cmovg  %rdi,%rdx
  4b2bd4:	49 29 d0             	sub    %rdx,%r8
  4b2bd7:	4c 89 c0             	mov    %r8,%rax
  4b2bda:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2bde:	4c 01 c0             	add    %r8,%rax
  4b2be1:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2be5:	48 01 d0             	add    %rdx,%rax
  4b2be8:	48 83 fa 01          	cmp    $0x1,%rdx
  4b2bec:	0f 84 c8 fa ff ff    	je     4b26ba <mc::runner::RlController::ComputeObservations()+0x4ea>
  4b2bf2:	e9 ef fa ff ff       	jmp    4b26e6 <mc::runner::RlController::ComputeObservations()+0x516>
  4b2bf7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  4b2bfe:	00 00 
  4b2c00:	45 31 f6             	xor    %r14d,%r14d
  4b2c03:	e9 49 f9 ff ff       	jmp    4b2551 <mc::runner::RlController::ComputeObservations()+0x381>
  4b2c08:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b2c0f:	00 
  4b2c10:	31 d2                	xor    %edx,%edx
  4b2c12:	4d 85 c0             	test   %r8,%r8
  4b2c15:	4c 89 c1             	mov    %r8,%rcx
  4b2c18:	49 0f 4e d0          	cmovle %r8,%rdx
  4b2c1c:	48 29 d1             	sub    %rdx,%rcx
  4b2c1f:	48 89 c8             	mov    %rcx,%rax
  4b2c22:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2c26:	48 01 c8             	add    %rcx,%rax
  4b2c29:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2c2d:	48 01 d0             	add    %rdx,%rax
  4b2c30:	e9 8c f7 ff ff       	jmp    4b23c1 <mc::runner::RlController::ComputeObservations()+0x1f1>
  4b2c35:	0f 1f 00             	nopl   (%rax)
  4b2c38:	31 d2                	xor    %edx,%edx
  4b2c3a:	48 85 ff             	test   %rdi,%rdi
  4b2c3d:	49 89 f8             	mov    %rdi,%r8
  4b2c40:	48 0f 4e d7          	cmovle %rdi,%rdx
  4b2c44:	49 29 d0             	sub    %rdx,%r8
  4b2c47:	4c 89 c0             	mov    %r8,%rax
  4b2c4a:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2c4e:	4c 01 c0             	add    %r8,%rax
  4b2c51:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2c55:	48 01 d0             	add    %rdx,%rax
  4b2c58:	e9 89 fa ff ff       	jmp    4b26e6 <mc::runner::RlController::ComputeObservations()+0x516>
  4b2c5d:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b2c64:	f2 41 0f 10 8c 24 10 	movsd  0x310(%r12),%xmm1
  4b2c6b:	03 00 00 
  4b2c6e:	f2 0f 10 15 52 30 ac 	movsd  0xac3052(%rip),%xmm2        # f75cc8 <typeinfo name for std::_Sp_counted_ptr_inplace<mc::parameter::Odometry, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>+0x1a8>
  4b2c75:	00 
  4b2c76:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4b2c7a:	45 31 c9             	xor    %r9d,%r9d
  4b2c7d:	f2 0f 5c ca          	subsd  %xmm2,%xmm1
  4b2c81:	66 0f 2f c8          	comisd %xmm0,%xmm1
  4b2c85:	0f 86 d2 00 00 00    	jbe    4b2d5d <mc::runner::RlController::ComputeObservations()+0xb8d>
  4b2c8b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4b2c90:	4c 8b 83 a0 02 00 00 	mov    0x2a0(%rbx),%r8
  4b2c97:	4c 89 c8             	mov    %r9,%rax
  4b2c9a:	48 8b b3 98 02 00 00 	mov    0x298(%rbx),%rsi
  4b2ca1:	49 83 c1 01          	add    $0x1,%r9
  4b2ca5:	4c 89 ca             	mov    %r9,%rdx
  4b2ca8:	49 0f af d0          	imul   %r8,%rdx
  4b2cac:	48 85 f6             	test   %rsi,%rsi
  4b2caf:	0f 84 2b 02 00 00    	je     4b2ee0 <mc::runner::RlController::ComputeObservations()+0xd10>
  4b2cb5:	49 0f af c0          	imul   %r8,%rax
  4b2cb9:	48 8d 3c d6          	lea    (%rsi,%rdx,8),%rdi
  4b2cbd:	48 8d 34 c6          	lea    (%rsi,%rax,8),%rsi
  4b2cc1:	40 f6 c6 07          	test   $0x7,%sil
  4b2cc5:	0f 84 7d 01 00 00    	je     4b2e48 <mc::runner::RlController::ComputeObservations()+0xc78>
  4b2ccb:	4c 89 c2             	mov    %r8,%rdx
  4b2cce:	4c 89 c0             	mov    %r8,%rax
  4b2cd1:	4d 85 c0             	test   %r8,%r8
  4b2cd4:	7e 5d                	jle    4b2d33 <mc::runner::RlController::ComputeObservations()+0xb63>
  4b2cd6:	31 c9                	xor    %ecx,%ecx
  4b2cd8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b2cdf:	00 
  4b2ce0:	f2 0f 10 04 cf       	movsd  (%rdi,%rcx,8),%xmm0
  4b2ce5:	f2 0f 11 04 ce       	movsd  %xmm0,(%rsi,%rcx,8)
  4b2cea:	48 83 c1 01          	add    $0x1,%rcx
  4b2cee:	48 39 ca             	cmp    %rcx,%rdx
  4b2cf1:	75 ed                	jne    4b2ce0 <mc::runner::RlController::ComputeObservations()+0xb10>
  4b2cf3:	48 39 d0             	cmp    %rdx,%rax
  4b2cf6:	7e 21                	jle    4b2d19 <mc::runner::RlController::ComputeObservations()+0xb49>
  4b2cf8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b2cff:	00 
  4b2d00:	66 0f 10 3c d7       	movupd (%rdi,%rdx,8),%xmm7
  4b2d05:	0f 29 3c d6          	movaps %xmm7,(%rsi,%rdx,8)
  4b2d09:	48 83 c2 02          	add    $0x2,%rdx
  4b2d0d:	48 39 d0             	cmp    %rdx,%rax
  4b2d10:	7f ee                	jg     4b2d00 <mc::runner::RlController::ComputeObservations()+0xb30>
  4b2d12:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b2d19:	49 39 c0             	cmp    %rax,%r8
  4b2d1c:	7e 15                	jle    4b2d33 <mc::runner::RlController::ComputeObservations()+0xb63>
  4b2d1e:	66 90                	xchg   %ax,%ax
  4b2d20:	f2 0f 10 04 c7       	movsd  (%rdi,%rax,8),%xmm0
  4b2d25:	f2 0f 11 04 c6       	movsd  %xmm0,(%rsi,%rax,8)
  4b2d2a:	48 83 c0 01          	add    $0x1,%rax
  4b2d2e:	49 39 c0             	cmp    %rax,%r8
  4b2d31:	75 ed                	jne    4b2d20 <mc::runner::RlController::ComputeObservations()+0xb50>
  4b2d33:	4d 85 c9             	test   %r9,%r9
  4b2d36:	0f 88 e4 00 00 00    	js     4b2e20 <mc::runner::RlController::ComputeObservations()+0xc50>
  4b2d3c:	66 0f ef c9          	pxor   %xmm1,%xmm1
  4b2d40:	f2 49 0f 2a c9       	cvtsi2sd %r9,%xmm1
  4b2d45:	f2 41 0f 10 84 24 10 	movsd  0x310(%r12),%xmm0
  4b2d4c:	03 00 00 
  4b2d4f:	f2 0f 5c c2          	subsd  %xmm2,%xmm0
  4b2d53:	66 0f 2f c1          	comisd %xmm1,%xmm0
  4b2d57:	0f 87 33 ff ff ff    	ja     4b2c90 <mc::runner::RlController::ComputeObservations()+0xac0>
  4b2d5d:	48 8b 83 a8 02 00 00 	mov    0x2a8(%rbx),%rax
  4b2d64:	48 8b b3 a0 02 00 00 	mov    0x2a0(%rbx),%rsi
  4b2d6b:	48 8b 8b 98 02 00 00 	mov    0x298(%rbx),%rcx
  4b2d72:	48 8b bb 88 02 00 00 	mov    0x288(%rbx),%rdi
  4b2d79:	48 83 e8 01          	sub    $0x1,%rax
  4b2d7d:	48 0f af c6          	imul   %rsi,%rax
  4b2d81:	48 85 c9             	test   %rcx,%rcx
  4b2d84:	0f 84 2a 04 00 00    	je     4b31b4 <mc::runner::RlController::ComputeObservations()+0xfe4>
  4b2d8a:	48 8d 0c c1          	lea    (%rcx,%rax,8),%rcx
  4b2d8e:	f6 c1 07             	test   $0x7,%cl
  4b2d91:	0f 84 8a 01 00 00    	je     4b2f21 <mc::runner::RlController::ComputeObservations()+0xd51>
  4b2d97:	48 89 f2             	mov    %rsi,%rdx
  4b2d9a:	48 89 f0             	mov    %rsi,%rax
  4b2d9d:	48 85 f6             	test   %rsi,%rsi
  4b2da0:	7e 51                	jle    4b2df3 <mc::runner::RlController::ComputeObservations()+0xc23>
  4b2da2:	45 31 c0             	xor    %r8d,%r8d
  4b2da5:	0f 1f 00             	nopl   (%rax)
  4b2da8:	f2 42 0f 10 04 c7    	movsd  (%rdi,%r8,8),%xmm0
  4b2dae:	f2 42 0f 11 04 c1    	movsd  %xmm0,(%rcx,%r8,8)
  4b2db4:	49 83 c0 01          	add    $0x1,%r8
  4b2db8:	4c 39 c2             	cmp    %r8,%rdx
  4b2dbb:	75 eb                	jne    4b2da8 <mc::runner::RlController::ComputeObservations()+0xbd8>
  4b2dbd:	48 39 c2             	cmp    %rax,%rdx
  4b2dc0:	7d 18                	jge    4b2dda <mc::runner::RlController::ComputeObservations()+0xc0a>
  4b2dc2:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b2dc8:	66 0f 10 14 d7       	movupd (%rdi,%rdx,8),%xmm2
  4b2dcd:	0f 29 14 d1          	movaps %xmm2,(%rcx,%rdx,8)
  4b2dd1:	48 83 c2 02          	add    $0x2,%rdx
  4b2dd5:	48 39 c2             	cmp    %rax,%rdx
  4b2dd8:	7c ee                	jl     4b2dc8 <mc::runner::RlController::ComputeObservations()+0xbf8>
  4b2dda:	48 39 c6             	cmp    %rax,%rsi
  4b2ddd:	7e 14                	jle    4b2df3 <mc::runner::RlController::ComputeObservations()+0xc23>
  4b2ddf:	90                   	nop
  4b2de0:	f2 0f 10 04 c7       	movsd  (%rdi,%rax,8),%xmm0
  4b2de5:	f2 0f 11 04 c1       	movsd  %xmm0,(%rcx,%rax,8)
  4b2dea:	48 83 c0 01          	add    $0x1,%rax
  4b2dee:	48 39 c6             	cmp    %rax,%rsi
  4b2df1:	75 ed                	jne    4b2de0 <mc::runner::RlController::ComputeObservations()+0xc10>
  4b2df3:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4b2df7:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
  4b2dfe:	00 00 
  4b2e00:	0f 85 5a 04 00 00    	jne    4b3260 <mc::runner::RlController::ComputeObservations()+0x1090>
  4b2e06:	48 81 c4 c8 00 00 00 	add    $0xc8,%rsp
  4b2e0d:	5b                   	pop    %rbx
  4b2e0e:	41 5c                	pop    %r12
  4b2e10:	41 5d                	pop    %r13
  4b2e12:	41 5e                	pop    %r14
  4b2e14:	41 5f                	pop    %r15
  4b2e16:	5d                   	pop    %rbp
  4b2e17:	c3                   	ret    
  4b2e18:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b2e1f:	00 
  4b2e20:	4c 89 c8             	mov    %r9,%rax
  4b2e23:	4c 89 ca             	mov    %r9,%rdx
  4b2e26:	66 0f ef c9          	pxor   %xmm1,%xmm1
  4b2e2a:	48 d1 e8             	shr    %rax
  4b2e2d:	83 e2 01             	and    $0x1,%edx
  4b2e30:	48 09 d0             	or     %rdx,%rax
  4b2e33:	f2 48 0f 2a c8       	cvtsi2sd %rax,%xmm1
  4b2e38:	f2 0f 58 c9          	addsd  %xmm1,%xmm1
  4b2e3c:	e9 04 ff ff ff       	jmp    4b2d45 <mc::runner::RlController::ComputeObservations()+0xb75>
  4b2e41:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  4b2e48:	48 89 f2             	mov    %rsi,%rdx
  4b2e4b:	48 c1 ea 03          	shr    $0x3,%rdx
  4b2e4f:	83 e2 01             	and    $0x1,%edx
  4b2e52:	49 39 d0             	cmp    %rdx,%r8
  4b2e55:	4c 89 c1             	mov    %r8,%rcx
  4b2e58:	49 0f 4e d0          	cmovle %r8,%rdx
  4b2e5c:	48 29 d1             	sub    %rdx,%rcx
  4b2e5f:	48 89 c8             	mov    %rcx,%rax
  4b2e62:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2e66:	48 01 c8             	add    %rcx,%rax
  4b2e69:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2e6d:	48 01 d0             	add    %rdx,%rax
  4b2e70:	48 83 fa 01          	cmp    $0x1,%rdx
  4b2e74:	0f 84 5c fe ff ff    	je     4b2cd6 <mc::runner::RlController::ComputeObservations()+0xb06>
  4b2e7a:	e9 74 fe ff ff       	jmp    4b2cf3 <mc::runner::RlController::ComputeObservations()+0xb23>
  4b2e7f:	90                   	nop
  4b2e80:	4c 89 c0             	mov    %r8,%rax
  4b2e83:	4c 89 c2             	mov    %r8,%rdx
  4b2e86:	66 0f ef c0          	pxor   %xmm0,%xmm0
  4b2e8a:	48 d1 e8             	shr    %rax
  4b2e8d:	83 e2 01             	and    $0x1,%edx
  4b2e90:	48 09 d0             	or     %rdx,%rax
  4b2e93:	f2 48 0f 2a c0       	cvtsi2sd %rax,%xmm0
  4b2e98:	f2 0f 58 c0          	addsd  %xmm0,%xmm0
  4b2e9c:	e9 af fc ff ff       	jmp    4b2b50 <mc::runner::RlController::ComputeObservations()+0x980>
  4b2ea1:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  4b2ea8:	48 89 ca             	mov    %rcx,%rdx
  4b2eab:	49 89 f9             	mov    %rdi,%r9
  4b2eae:	48 c1 ea 03          	shr    $0x3,%rdx
  4b2eb2:	83 e2 01             	and    $0x1,%edx
  4b2eb5:	48 39 fa             	cmp    %rdi,%rdx
  4b2eb8:	48 0f 4f d7          	cmovg  %rdi,%rdx
  4b2ebc:	49 29 d1             	sub    %rdx,%r9
  4b2ebf:	4c 89 c8             	mov    %r9,%rax
  4b2ec2:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2ec6:	4c 01 c8             	add    %r9,%rax
  4b2ec9:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2ecd:	48 01 d0             	add    %rdx,%rax
  4b2ed0:	48 83 fa 01          	cmp    $0x1,%rdx
  4b2ed4:	0f 84 03 fc ff ff    	je     4b2add <mc::runner::RlController::ComputeObservations()+0x90d>
  4b2eda:	e9 16 fc ff ff       	jmp    4b2af5 <mc::runner::RlController::ComputeObservations()+0x925>
  4b2edf:	90                   	nop
  4b2ee0:	31 ff                	xor    %edi,%edi
  4b2ee2:	31 d2                	xor    %edx,%edx
  4b2ee4:	e9 69 ff ff ff       	jmp    4b2e52 <mc::runner::RlController::ComputeObservations()+0xc82>
  4b2ee9:	31 d2                	xor    %edx,%edx
  4b2eeb:	48 85 ff             	test   %rdi,%rdi
  4b2eee:	49 89 f9             	mov    %rdi,%r9
  4b2ef1:	48 0f 4e d7          	cmovle %rdi,%rdx
  4b2ef5:	49 29 d1             	sub    %rdx,%r9
  4b2ef8:	4c 89 c8             	mov    %r9,%rax
  4b2efb:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2eff:	4c 01 c8             	add    %r9,%rax
  4b2f02:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2f06:	48 01 d0             	add    %rdx,%rax
  4b2f09:	e9 e7 fb ff ff       	jmp    4b2af5 <mc::runner::RlController::ComputeObservations()+0x925>
  4b2f0e:	f6 c2 08             	test   $0x8,%dl
  4b2f11:	0f 84 15 03 00 00    	je     4b322c <mc::runner::RlController::ComputeObservations()+0x105c>
  4b2f17:	b9 01 00 00 00       	mov    $0x1,%ecx
  4b2f1c:	e9 d2 f9 ff ff       	jmp    4b28f3 <mc::runner::RlController::ComputeObservations()+0x723>
  4b2f21:	48 89 ca             	mov    %rcx,%rdx
  4b2f24:	49 89 f0             	mov    %rsi,%r8
  4b2f27:	48 c1 ea 03          	shr    $0x3,%rdx
  4b2f2b:	83 e2 01             	and    $0x1,%edx
  4b2f2e:	48 39 f2             	cmp    %rsi,%rdx
  4b2f31:	48 0f 4f d6          	cmovg  %rsi,%rdx
  4b2f35:	49 29 d0             	sub    %rdx,%r8
  4b2f38:	4c 89 c0             	mov    %r8,%rax
  4b2f3b:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b2f3f:	4c 01 c0             	add    %r8,%rax
  4b2f42:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b2f46:	48 01 d0             	add    %rdx,%rax
  4b2f49:	48 83 fa 01          	cmp    $0x1,%rdx
  4b2f4d:	0f 84 4f fe ff ff    	je     4b2da2 <mc::runner::RlController::ComputeObservations()+0xbd2>
  4b2f53:	e9 7d fe ff ff       	jmp    4b2dd5 <mc::runner::RlController::ComputeObservations()+0xc05>
  4b2f58:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b2f5f:	00 
  4b2f60:	48 89 df             	mov    %rbx,%rdi
  4b2f63:	e8 08 c6 ff ff       	call   4af570 <mc::runner::RlController::UpdateMocapSwingArm()>
  4b2f68:	4c 8b a3 e0 00 00 00 	mov    0xe0(%rbx),%r12
  4b2f6f:	e9 a8 f2 ff ff       	jmp    4b221c <mc::runner::RlController::ComputeObservations()+0x4c>
  4b2f74:	48 8b b5 10 ff ff ff 	mov    -0xf0(%rbp),%rsi
  4b2f7b:	48 8d bd 50 ff ff ff 	lea    -0xb0(%rbp),%rdi
  4b2f82:	48 c7 45 80 0c 00 00 	movq   $0xc,-0x80(%rbp)
  4b2f89:	00 
  4b2f8a:	48 c7 45 90 00 00 00 	movq   $0x0,-0x70(%rbp)
  4b2f91:	00 
  4b2f92:	e8 29 5a f8 ff       	call   4389c0 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> > >(Eigen::DenseBase<Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> > > const&)>
  4b2f97:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b2f9b:	4c 8b b5 50 ff ff ff 	mov    -0xb0(%rbp),%r14
  4b2fa2:	8b 50 28             	mov    0x28(%rax),%edx
  4b2fa5:	85 d2                	test   %edx,%edx
  4b2fa7:	0f 8e 31 01 00 00    	jle    4b30de <mc::runner::RlController::ComputeObservations()+0xf0e>
  4b2fad:	4d 89 f4             	mov    %r14,%r12
  4b2fb0:	45 31 ed             	xor    %r13d,%r13d
  4b2fb3:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4b2fb8:	48 8b 80 e0 00 00 00 	mov    0xe0(%rax),%rax
  4b2fbf:	48 8b 4b 40          	mov    0x40(%rbx),%rcx
  4b2fc3:	48 8b bd 10 ff ff ff 	mov    -0xf0(%rbp),%rdi
  4b2fca:	4c 8b bb e0 00 00 00 	mov    0xe0(%rbx),%r15
  4b2fd1:	4a 63 14 a8          	movslq (%rax,%r13,4),%rdx
  4b2fd5:	48 89 d0             	mov    %rdx,%rax
  4b2fd8:	48 c1 e0 04          	shl    $0x4,%rax
  4b2fdc:	48 03 83 18 01 00 00 	add    0x118(%rbx),%rax
  4b2fe3:	48 89 85 30 ff ff ff 	mov    %rax,-0xd0(%rbp)
  4b2fea:	48 8d 04 d5 00 00 00 	lea    0x0(,%rdx,8),%rax
  4b2ff1:	00 
  4b2ff2:	48 29 d0             	sub    %rdx,%rax
  4b2ff5:	48 8b 91 80 14 00 00 	mov    0x1480(%rcx),%rdx
  4b2ffc:	48 8d 34 c2          	lea    (%rdx,%rax,8),%rsi
  4b3000:	e8 1b 5e fa ff       	call   458e20 <mc::data::AtomicData<Eigen::Matrix<double, -1, 1, 0, -1, 1>, void>::operator()() const>
  4b3005:	f2 41 0f 10 8f d0 04 	movsd  0x4d0(%r15),%xmm1
  4b300c:	00 00 
  4b300e:	48 8b 7d 80          	mov    -0x80(%rbp),%rdi
  4b3012:	f2 0f 11 8d 48 ff ff 	movsd  %xmm1,-0xb8(%rbp)
  4b3019:	ff 
  4b301a:	e8 c1 7b 33 00       	call   7eabe0 <free>
  4b301f:	4d 85 f6             	test   %r14,%r14
  4b3022:	f2 0f 10 8d 48 ff ff 	movsd  -0xb8(%rbp),%xmm1
  4b3029:	ff 
  4b302a:	0f 84 68 01 00 00    	je     4b3198 <mc::runner::RlController::ComputeObservations()+0xfc8>
  4b3030:	48 8b 85 30 ff ff ff 	mov    -0xd0(%rbp),%rax
  4b3037:	48 8b 4d 80          	mov    -0x80(%rbp),%rcx
  4b303b:	4c 89 e7             	mov    %r12,%rdi
  4b303e:	be 06 00 00 00       	mov    $0x6,%esi
  4b3043:	41 b8 06 00 00 00    	mov    $0x6,%r8d
  4b3049:	48 8b 10             	mov    (%rax),%rdx
  4b304c:	41 f6 c4 07          	test   $0x7,%r12b
  4b3050:	0f 84 13 01 00 00    	je     4b3169 <mc::runner::RlController::ComputeObservations()+0xf99>
  4b3056:	31 c0                	xor    %eax,%eax
  4b3058:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4b305f:	00 
  4b3060:	f2 0f 10 04 c1       	movsd  (%rcx,%rax,8),%xmm0
  4b3065:	f2 0f 5c 04 c2       	subsd  (%rdx,%rax,8),%xmm0
  4b306a:	f2 0f 5e c1          	divsd  %xmm1,%xmm0
  4b306e:	f2 41 0f 11 04 c4    	movsd  %xmm0,(%r12,%rax,8)
  4b3074:	48 83 c0 01          	add    $0x1,%rax
  4b3078:	4c 39 c0             	cmp    %r8,%rax
  4b307b:	75 e3                	jne    4b3060 <mc::runner::RlController::ComputeObservations()+0xe90>
  4b307d:	48 39 f0             	cmp    %rsi,%rax
  4b3080:	7d 2d                	jge    4b30af <mc::runner::RlController::ComputeObservations()+0xedf>
  4b3082:	b8 01 00 00 00       	mov    $0x1,%eax
  4b3087:	66 0f 28 d1          	movapd %xmm1,%xmm2
  4b308b:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
  4b308f:	90                   	nop
  4b3090:	66 0f 10 04 c1       	movupd (%rcx,%rax,8),%xmm0
  4b3095:	66 0f 10 3c c2       	movupd (%rdx,%rax,8),%xmm7
  4b309a:	66 0f 5c c7          	subpd  %xmm7,%xmm0
  4b309e:	66 0f 5e c2          	divpd  %xmm2,%xmm0
  4b30a2:	0f 29 04 c7          	movaps %xmm0,(%rdi,%rax,8)
  4b30a6:	48 83 c0 02          	add    $0x2,%rax
  4b30aa:	48 39 c6             	cmp    %rax,%rsi
  4b30ad:	7f e1                	jg     4b3090 <mc::runner::RlController::ComputeObservations()+0xec0>
  4b30af:	48 83 fe 05          	cmp    $0x5,%rsi
  4b30b3:	75 13                	jne    4b30c8 <mc::runner::RlController::ComputeObservations()+0xef8>
  4b30b5:	f2 0f 10 41 28       	movsd  0x28(%rcx),%xmm0
  4b30ba:	f2 0f 5c 42 28       	subsd  0x28(%rdx),%xmm0
  4b30bf:	f2 0f 5e c1          	divsd  %xmm1,%xmm0
  4b30c3:	f2 0f 11 47 28       	movsd  %xmm0,0x28(%rdi)
  4b30c8:	48 8b 43 30          	mov    0x30(%rbx),%rax
  4b30cc:	49 83 c5 01          	add    $0x1,%r13
  4b30d0:	49 83 c4 30          	add    $0x30,%r12
  4b30d4:	44 39 68 28          	cmp    %r13d,0x28(%rax)
  4b30d8:	0f 8f da fe ff ff    	jg     4b2fb8 <mc::runner::RlController::ComputeObservations()+0xde8>
  4b30de:	48 8b 93 88 02 00 00 	mov    0x288(%rbx),%rdx
  4b30e5:	48 85 d2             	test   %rdx,%rdx
  4b30e8:	0f 84 4d 01 00 00    	je     4b323b <mc::runner::RlController::ComputeObservations()+0x106b>
  4b30ee:	48 8d b2 e8 00 00 00 	lea    0xe8(%rdx),%rsi
  4b30f5:	b9 0c 00 00 00       	mov    $0xc,%ecx
  4b30fa:	bf 0c 00 00 00       	mov    $0xc,%edi
  4b30ff:	f6 c2 07             	test   $0x7,%dl
  4b3102:	74 7b                	je     4b317f <mc::runner::RlController::ComputeObservations()+0xfaf>
  4b3104:	31 c0                	xor    %eax,%eax
  4b3106:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4b310d:	00 00 00 
  4b3110:	f2 41 0f 10 04 c6    	movsd  (%r14,%rax,8),%xmm0
  4b3116:	f2 0f 11 84 c2 e8 00 	movsd  %xmm0,0xe8(%rdx,%rax,8)
  4b311d:	00 00 
  4b311f:	48 83 c0 01          	add    $0x1,%rax
  4b3123:	48 39 c7             	cmp    %rax,%rdi
  4b3126:	75 e8                	jne    4b3110 <mc::runner::RlController::ComputeObservations()+0xf40>
  4b3128:	48 39 f9             	cmp    %rdi,%rcx
  4b312b:	7e 1e                	jle    4b314b <mc::runner::RlController::ComputeObservations()+0xf7b>
  4b312d:	b8 01 00 00 00       	mov    $0x1,%eax
  4b3132:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4b3138:	66 41 0f 10 24 c6    	movupd (%r14,%rax,8),%xmm4
  4b313e:	0f 29 24 c6          	movaps %xmm4,(%rsi,%rax,8)
  4b3142:	48 83 c0 02          	add    $0x2,%rax
  4b3146:	48 39 c1             	cmp    %rax,%rcx
  4b3149:	7f ed                	jg     4b3138 <mc::runner::RlController::ComputeObservations()+0xf68>
  4b314b:	48 83 f9 0b          	cmp    $0xb,%rcx
  4b314f:	75 0b                	jne    4b315c <mc::runner::RlController::ComputeObservations()+0xf8c>
  4b3151:	f2 41 0f 10 46 58    	movsd  0x58(%r14),%xmm0
  4b3157:	f2 0f 11 46 58       	movsd  %xmm0,0x58(%rsi)
  4b315c:	4c 89 f7             	mov    %r14,%rdi
  4b315f:	e8 7c 7a 33 00       	call   7eabe0 <free>
  4b3164:	e9 0b f9 ff ff       	jmp    4b2a74 <mc::runner::RlController::ComputeObservations()+0x8a4>
  4b3169:	41 f6 c4 08          	test   $0x8,%r12b
  4b316d:	74 39                	je     4b31a8 <mc::runner::RlController::ComputeObservations()+0xfd8>
  4b316f:	be 05 00 00 00       	mov    $0x5,%esi
  4b3174:	41 b8 01 00 00 00    	mov    $0x1,%r8d
  4b317a:	e9 d7 fe ff ff       	jmp    4b3056 <mc::runner::RlController::ComputeObservations()+0xe86>
  4b317f:	40 f6 c6 08          	test   $0x8,%sil
  4b3183:	0f 84 af 00 00 00    	je     4b3238 <mc::runner::RlController::ComputeObservations()+0x1068>
  4b3189:	b9 0b 00 00 00       	mov    $0xb,%ecx
  4b318e:	bf 01 00 00 00       	mov    $0x1,%edi
  4b3193:	e9 6c ff ff ff       	jmp    4b3104 <mc::runner::RlController::ComputeObservations()+0xf34>
  4b3198:	48 8b 85 30 ff ff ff 	mov    -0xd0(%rbp),%rax
  4b319f:	48 8b 4d 80          	mov    -0x80(%rbp),%rcx
  4b31a3:	31 ff                	xor    %edi,%edi
  4b31a5:	48 8b 10             	mov    (%rax),%rdx
  4b31a8:	be 06 00 00 00       	mov    $0x6,%esi
  4b31ad:	31 c0                	xor    %eax,%eax
  4b31af:	e9 d3 fe ff ff       	jmp    4b3087 <mc::runner::RlController::ComputeObservations()+0xeb7>
  4b31b4:	31 d2                	xor    %edx,%edx
  4b31b6:	48 85 f6             	test   %rsi,%rsi
  4b31b9:	49 89 f0             	mov    %rsi,%r8
  4b31bc:	48 0f 4e d6          	cmovle %rsi,%rdx
  4b31c0:	49 29 d0             	sub    %rdx,%r8
  4b31c3:	4c 89 c0             	mov    %r8,%rax
  4b31c6:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b31ca:	4c 01 c0             	add    %r8,%rax
  4b31cd:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b31d1:	48 01 d0             	add    %rdx,%rax
  4b31d4:	e9 fc fb ff ff       	jmp    4b2dd5 <mc::runner::RlController::ComputeObservations()+0xc05>
  4b31d9:	31 d2                	xor    %edx,%edx
  4b31db:	48 85 ff             	test   %rdi,%rdi
  4b31de:	49 89 f8             	mov    %rdi,%r8
  4b31e1:	48 0f 4e d7          	cmovle %rdi,%rdx
  4b31e5:	49 29 d0             	sub    %rdx,%r8
  4b31e8:	4c 89 c0             	mov    %r8,%rax
  4b31eb:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b31ef:	4c 01 c0             	add    %r8,%rax
  4b31f2:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b31f6:	48 01 d0             	add    %rdx,%rax
  4b31f9:	e9 38 f6 ff ff       	jmp    4b2836 <mc::runner::RlController::ComputeObservations()+0x666>
  4b31fe:	48 8d 83 88 02 00 00 	lea    0x288(%rbx),%rax
  4b3205:	4c 89 bd 10 ff ff ff 	mov    %r15,-0xf0(%rbp)
  4b320c:	48 8b b3 b0 02 00 00 	mov    0x2b0(%rbx),%rsi
  4b3213:	f2 41 0f 2c bc 24 18 	cvttsd2si 0x318(%r12),%edi
  4b321a:	03 00 00 
  4b321d:	48 89 85 48 ff ff ff 	mov    %rax,-0xb8(%rbp)
  4b3224:	48 63 ff             	movslq %edi,%rdi
  4b3227:	e9 a6 f5 ff ff       	jmp    4b27d2 <mc::runner::RlController::ComputeObservations()+0x602>
  4b322c:	be 02 00 00 00       	mov    $0x2,%esi
  4b3231:	31 c0                	xor    %eax,%eax
  4b3233:	e9 ef f6 ff ff       	jmp    4b2927 <mc::runner::RlController::ComputeObservations()+0x757>
  4b3238:	48 89 f2             	mov    %rsi,%rdx
  4b323b:	48 89 d6             	mov    %rdx,%rsi
  4b323e:	b9 0c 00 00 00       	mov    $0xc,%ecx
  4b3243:	31 c0                	xor    %eax,%eax
  4b3245:	e9 ee fe ff ff       	jmp    4b3138 <mc::runner::RlController::ComputeObservations()+0xf68>
  4b324a:	48 8b 55 c8          	mov    -0x38(%rbp),%rdx
  4b324e:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
  4b3255:	00 00 
  4b3257:	75 07                	jne    4b3260 <mc::runner::RlController::ComputeObservations()+0x1090>
  4b3259:	89 c7                	mov    %eax,%edi
  4b325b:	e8 80 0e c9 ff       	call   1440e0 <std::__throw_system_error(int)@plt>
  4b3260:	e8 9b 0c c9 ff       	call   143f00 <__stack_chk_fail@plt>
  4b3265:	f3 0f 1e fa          	endbr64 
  4b3269:	48 89 c3             	mov    %rax,%rbx
  4b326c:	e9 6b ca ca ff       	jmp    15fcdc <mc::runner::RlController::ComputeObservations() [clone .cold]+0x14>
  4b3271:	f3 0f 1e fa          	endbr64 
  4b3275:	48 89 c3             	mov    %rax,%rbx
  4b3278:	e9 7e ca ca ff       	jmp    15fcfb <mc::runner::RlController::ComputeObservations() [clone .cold]+0x33>
  4b327d:	f3 0f 1e fa          	endbr64 
  4b3281:	48 89 c3             	mov    %rax,%rbx
  4b3284:	e9 7b ca ca ff       	jmp    15fd04 <mc::runner::RlController::ComputeObservations() [clone .cold]+0x3c>
  4b3289:	f3 0f 1e fa          	endbr64 
  4b328d:	48 89 c3             	mov    %rax,%rbx
  4b3290:	e9 6f ca ca ff       	jmp    15fd04 <mc::runner::RlController::ComputeObservations() [clone .cold]+0x3c>
  4b3295:	f3 0f 1e fa          	endbr64 
  4b3299:	48 89 c3             	mov    %rax,%rbx
  4b329c:	e9 a8 ca ca ff       	jmp    15fd49 <mc::runner::RlController::ComputeObservations() [clone .cold]+0x81>
  4b32a1:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4b32a8:	00 00 00 
  4b32ab:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

00000000004b32b0 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)>:
  4b32b0:	f3 0f 1e fa          	endbr64 
  4b32b4:	55                   	push   %rbp
  4b32b5:	31 c9                	xor    %ecx,%ecx
  4b32b7:	48 89 e5             	mov    %rsp,%rbp
  4b32ba:	41 56                	push   %r14
  4b32bc:	41 55                	push   %r13
  4b32be:	49 89 fd             	mov    %rdi,%r13
  4b32c1:	53                   	push   %rbx
  4b32c2:	48 83 ec 18          	sub    $0x18,%rsp
  4b32c6:	4c 8b b6 90 00 00 00 	mov    0x90(%rsi),%r14
  4b32cd:	48 c7 47 08 00 00 00 	movq   $0x0,0x8(%rdi)
  4b32d4:	00 
  4b32d5:	48 c7 07 00 00 00 00 	movq   $0x0,(%rdi)
  4b32dc:	49 8b 5e 08          	mov    0x8(%r14),%rbx
  4b32e0:	48 85 db             	test   %rbx,%rbx
  4b32e3:	0f 8f b7 00 00 00    	jg     4b33a0 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0xf0>
  4b32e9:	48 8b 46 70          	mov    0x70(%rsi),%rax
  4b32ed:	48 8b 7e 18          	mov    0x18(%rsi),%rdi
  4b32f1:	49 89 5d 08          	mov    %rbx,0x8(%r13)
  4b32f5:	f2 0f 10 56 60       	movsd  0x60(%rsi),%xmm2
  4b32fa:	4d 8b 0e             	mov    (%r14),%r9
  4b32fd:	4c 8b 00             	mov    (%rax),%r8
  4b3300:	48 8b 86 80 00 00 00 	mov    0x80(%rsi),%rax
  4b3307:	48 8b 30             	mov    (%rax),%rsi
  4b330a:	48 89 d8             	mov    %rbx,%rax
  4b330d:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b3311:	48 01 d8             	add    %rbx,%rax
  4b3314:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b3318:	7e 41                	jle    4b335b <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0xab>
  4b331a:	66 0f 28 da          	movapd %xmm2,%xmm3
  4b331e:	31 d2                	xor    %edx,%edx
  4b3320:	66 0f 14 db          	unpcklpd %xmm3,%xmm3
  4b3324:	0f 1f 40 00          	nopl   0x0(%rax)
  4b3328:	66 0f 10 04 d7       	movupd (%rdi,%rdx,8),%xmm0
  4b332d:	66 41 0f 10 24 d0    	movupd (%r8,%rdx,8),%xmm4
  4b3333:	66 0f 10 0c d6       	movupd (%rsi,%rdx,8),%xmm1
  4b3338:	66 0f 59 c3          	mulpd  %xmm3,%xmm0
  4b333c:	66 0f 58 c4          	addpd  %xmm4,%xmm0
  4b3340:	66 0f 5f c8          	maxpd  %xmm0,%xmm1
  4b3344:	66 41 0f 10 04 d1    	movupd (%r9,%rdx,8),%xmm0
  4b334a:	66 0f 5d c1          	minpd  %xmm1,%xmm0
  4b334e:	0f 29 04 d1          	movaps %xmm0,(%rcx,%rdx,8)
  4b3352:	48 83 c2 02          	add    $0x2,%rdx
  4b3356:	48 39 d0             	cmp    %rdx,%rax
  4b3359:	7f cd                	jg     4b3328 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0x78>
  4b335b:	48 39 c3             	cmp    %rax,%rbx
  4b335e:	7e 34                	jle    4b3394 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0xe4>
  4b3360:	f2 0f 10 04 c7       	movsd  (%rdi,%rax,8),%xmm0
  4b3365:	f2 0f 10 0c c6       	movsd  (%rsi,%rax,8),%xmm1
  4b336a:	f2 0f 59 c2          	mulsd  %xmm2,%xmm0
  4b336e:	f2 41 0f 58 04 c0    	addsd  (%r8,%rax,8),%xmm0
  4b3374:	f2 0f 5f c8          	maxsd  %xmm0,%xmm1
  4b3378:	66 0f 28 c1          	movapd %xmm1,%xmm0
  4b337c:	f2 41 0f 10 0c c1    	movsd  (%r9,%rax,8),%xmm1
  4b3382:	f2 0f 5d c8          	minsd  %xmm0,%xmm1
  4b3386:	f2 0f 11 0c c1       	movsd  %xmm1,(%rcx,%rax,8)
  4b338b:	48 83 c0 01          	add    $0x1,%rax
  4b338f:	48 39 c3             	cmp    %rax,%rbx
  4b3392:	75 cc                	jne    4b3360 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0xb0>
  4b3394:	48 83 c4 18          	add    $0x18,%rsp
  4b3398:	5b                   	pop    %rbx
  4b3399:	41 5d                	pop    %r13
  4b339b:	41 5e                	pop    %r14
  4b339d:	5d                   	pop    %rbp
  4b339e:	c3                   	ret    
  4b339f:	90                   	nop
  4b33a0:	48 89 d8             	mov    %rbx,%rax
  4b33a3:	48 c1 e8 3d          	shr    $0x3d,%rax
  4b33a7:	75 26                	jne    4b33cf <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0x11f>
  4b33a9:	48 8d 3c dd 00 00 00 	lea    0x0(,%rbx,8),%rdi
  4b33b0:	00 
  4b33b1:	48 89 75 d8          	mov    %rsi,-0x28(%rbp)
  4b33b5:	e8 06 78 33 00       	call   7eabc0 <__TBB_malloc_proxy>
  4b33ba:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
  4b33be:	48 85 c0             	test   %rax,%rax
  4b33c1:	48 89 c1             	mov    %rax,%rcx
  4b33c4:	74 0e                	je     4b33d4 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0x124>
  4b33c6:	49 89 45 00          	mov    %rax,0x0(%r13)
  4b33ca:	e9 1a ff ff ff       	jmp    4b32e9 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_min_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_max_op<double, double, 0>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Block<Eigen::Matrix<double, -1, 1, 0, -1, 1>, -1, 1, false> const, Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> > const&)+0x39>
  4b33cf:	e8 0b ca c9 ff       	call   14fddf <Eigen::internal::throw_std_bad_alloc()>
  4b33d4:	e8 06 ca c9 ff       	call   14fddf <Eigen::internal::throw_std_bad_alloc()>
  4b33d9:	f3 0f 1e fa          	endbr64 
  4b33dd:	48 89 c3             	mov    %rax,%rbx
  4b33e0:	49 8b 7d 00          	mov    0x0(%r13),%rdi
  4b33e4:	e8 f7 77 33 00       	call   7eabe0 <free>
  4b33e9:	48 89 df             	mov    %rbx,%rdi
  4b33ec:	e8 ff 10 c9 ff       	call   1444f0 <_Unwind_Resume@plt>
  4b33f1:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
  4b33f8:	00 00 00 
  4b33fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

00000000004b3400 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)>:
  4b3400:	f3 0f 1e fa          	endbr64 
  4b3404:	55                   	push   %rbp
  4b3405:	31 c9                	xor    %ecx,%ecx
  4b3407:	48 89 e5             	mov    %rsp,%rbp
  4b340a:	41 56                	push   %r14
  4b340c:	41 55                	push   %r13
  4b340e:	49 89 fd             	mov    %rdi,%r13
  4b3411:	41 54                	push   %r12
  4b3413:	49 89 f4             	mov    %rsi,%r12
  4b3416:	53                   	push   %rbx
  4b3417:	4c 8b 76 30          	mov    0x30(%rsi),%r14
  4b341b:	48 c7 47 08 00 00 00 	movq   $0x0,0x8(%rdi)
  4b3422:	00 
  4b3423:	49 8b 5e 08          	mov    0x8(%r14),%rbx
  4b3427:	48 c7 07 00 00 00 00 	movq   $0x0,(%rdi)
  4b342e:	48 85 db             	test   %rbx,%rbx
  4b3431:	0f 8f c9 00 00 00    	jg     4b3500 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0x100>
  4b3437:	49 8b 04 24          	mov    (%r12),%rax
  4b343b:	4d 8b 16             	mov    (%r14),%r10
  4b343e:	49 89 5d 08          	mov    %rbx,0x8(%r13)
  4b3442:	31 d2                	xor    %edx,%edx
  4b3444:	f2 0f 10 15 7c 28 ac 	movsd  0xac287c(%rip),%xmm2        # f75cc8 <typeinfo name for std::_Sp_counted_ptr_inplace<mc::parameter::Odometry, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>+0x1a8>
  4b344b:	00 
  4b344c:	48 8b 30             	mov    (%rax),%rsi
  4b344f:	49 8b 44 24 10       	mov    0x10(%r12),%rax
  4b3454:	66 0f 14 d2          	unpcklpd %xmm2,%xmm2
  4b3458:	48 8b 38             	mov    (%rax),%rdi
  4b345b:	49 8b 44 24 20       	mov    0x20(%r12),%rax
  4b3460:	4c 8b 00             	mov    (%rax),%r8
  4b3463:	49 8b 44 24 28       	mov    0x28(%r12),%rax
  4b3468:	4c 8b 08             	mov    (%rax),%r9
  4b346b:	48 89 d8             	mov    %rbx,%rax
  4b346e:	48 c1 e8 3f          	shr    $0x3f,%rax
  4b3472:	48 01 d8             	add    %rbx,%rax
  4b3475:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
  4b3479:	7e 36                	jle    4b34b1 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0xb1>
  4b347b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4b3480:	66 41 0f 28 04 d2    	movapd (%r10,%rdx,8),%xmm0
  4b3486:	66 41 0f 59 04 d1    	mulpd  (%r9,%rdx,8),%xmm0
  4b348c:	66 0f 28 ca          	movapd %xmm2,%xmm1
  4b3490:	66 0f 5e 0c d7       	divpd  (%rdi,%rdx,8),%xmm1
  4b3495:	66 41 0f 58 04 d0    	addpd  (%r8,%rdx,8),%xmm0
  4b349b:	66 0f 59 c1          	mulpd  %xmm1,%xmm0
  4b349f:	66 0f 58 04 d6       	addpd  (%rsi,%rdx,8),%xmm0
  4b34a4:	0f 29 04 d1          	movaps %xmm0,(%rcx,%rdx,8)
  4b34a8:	48 83 c2 02          	add    $0x2,%rdx
  4b34ac:	48 39 d0             	cmp    %rdx,%rax
  4b34af:	7f cf                	jg     4b3480 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0x80>
  4b34b1:	f2 0f 10 15 0f 28 ac 	movsd  0xac280f(%rip),%xmm2        # f75cc8 <typeinfo name for std::_Sp_counted_ptr_inplace<mc::parameter::Odometry, std::allocator<void>, (__gnu_cxx::_Lock_policy)2>+0x1a8>
  4b34b8:	00 
  4b34b9:	48 39 c3             	cmp    %rax,%rbx
  4b34bc:	7e 34                	jle    4b34f2 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0xf2>
  4b34be:	66 90                	xchg   %ax,%ax
  4b34c0:	f2 41 0f 10 04 c1    	movsd  (%r9,%rax,8),%xmm0
  4b34c6:	f2 41 0f 59 04 c2    	mulsd  (%r10,%rax,8),%xmm0
  4b34cc:	66 0f 28 ca          	movapd %xmm2,%xmm1
  4b34d0:	f2 0f 5e 0c c7       	divsd  (%rdi,%rax,8),%xmm1
  4b34d5:	f2 41 0f 58 04 c0    	addsd  (%r8,%rax,8),%xmm0
  4b34db:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
  4b34df:	f2 0f 58 04 c6       	addsd  (%rsi,%rax,8),%xmm0
  4b34e4:	f2 0f 11 04 c1       	movsd  %xmm0,(%rcx,%rax,8)
  4b34e9:	48 83 c0 01          	add    $0x1,%rax
  4b34ed:	48 39 c3             	cmp    %rax,%rbx
  4b34f0:	75 ce                	jne    4b34c0 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0xc0>
  4b34f2:	5b                   	pop    %rbx
  4b34f3:	41 5c                	pop    %r12
  4b34f5:	41 5d                	pop    %r13
  4b34f7:	41 5e                	pop    %r14
  4b34f9:	5d                   	pop    %rbp
  4b34fa:	c3                   	ret    
  4b34fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4b3500:	48 89 d8             	mov    %rbx,%rax
  4b3503:	48 c1 e8 3d          	shr    $0x3d,%rax
  4b3507:	75 1e                	jne    4b3527 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0x127>
  4b3509:	48 8d 3c dd 00 00 00 	lea    0x0(,%rbx,8),%rdi
  4b3510:	00 
  4b3511:	e8 aa 76 33 00       	call   7eabc0 <__TBB_malloc_proxy>
  4b3516:	48 89 c1             	mov    %rax,%rcx
  4b3519:	48 85 c0             	test   %rax,%rax
  4b351c:	74 0e                	je     4b352c <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0x12c>
  4b351e:	49 89 45 00          	mov    %rax,0x0(%r13)
  4b3522:	e9 10 ff ff ff       	jmp    4b3437 <Eigen::PlainObjectBase<Eigen::Matrix<double, -1, 1, 0, -1, 1> >::PlainObjectBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> >(Eigen::DenseBase<Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_inverse_op<double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double, double>, Eigen::Matrix<double, -1, 1, 0, -1, 1> const, Eigen::Matrix<double, -1, 1, 0, -1, 1> const> const> const> const> > const&)+0x37>
  4b3527:	e8 b3 c8 c9 ff       	call   14fddf <Eigen::internal::throw_std_bad_alloc()>
  4b352c:	e8 ae c8 c9 ff       	call   14fddf <Eigen::internal::throw_std_bad_alloc()>
  4b3531:	f3 0f 1e fa          	endbr64 
  4b3535:	48 89 c3             	mov    %rax,%rbx
  4b3538:	49 8b 7d 00          	mov    0x0(%r13),%rdi
  4b353c:	e8 9f 76 33 00       	call   7eabe0 <free>
  4b3541:	48 89 df             	mov    %rbx,%rdi
  4b3544:	e8 a7 0f c9 ff       	call   1444f0 <_Unwind_Resume@plt>
  4b3549:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
