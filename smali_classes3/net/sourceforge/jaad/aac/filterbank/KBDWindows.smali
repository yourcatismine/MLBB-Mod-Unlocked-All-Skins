.class interface abstract Lnet/sourceforge/jaad/aac/filterbank/KBDWindows;
.super Ljava/lang/Object;
.source "KBDWindows.java"


# static fields
.field public static final KBD_1024:[F

.field public static final KBD_120:[F

.field public static final KBD_128:[F

.field public static final KBD_960:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x400

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/filterbank/KBDWindows;->KBD_1024:[F

    const/16 v0, 0x80

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lnet/sourceforge/jaad/aac/filterbank/KBDWindows;->KBD_128:[F

    const/16 v0, 0x3c0

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    sput-object v0, Lnet/sourceforge/jaad/aac/filterbank/KBDWindows;->KBD_960:[F

    const/16 v0, 0x78

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    sput-object v0, Lnet/sourceforge/jaad/aac/filterbank/KBDWindows;->KBD_120:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x399962f2
        0x39e16fb3
        0x3a0f5326
        0x3a2ba86e
        0x3a46e3a0
        0x3a619971
        0x3a7c1fa8
        0x3a8b5668
        0x3a98b309
        0x3aa63310
        0x3ab3e07c
        0x3ac1c310
        0x3acfe100
        0x3ade3f64
        0x3aece283
        0x3afbce05
        0x3b05828f
        0x3b0d4550
        0x3b15308d
        0x3b1d456f
        0x3b258506
        0x3b2df053
        0x3b368843
        0x3b3f4dba
        0x3b484190
        0x3b516492
        0x3b5ab788
        0x3b643b33
        0x3b6df050
        0x3b77d794
        0x3b80f8d9
        0x3b861fae
        0x3b8b609e
        0x3b90bbff
        0x3b963224
        0x3b9bc362
        0x3ba17009
        0x3ba7386c
        0x3bad1cdc
        0x3bb31da8
        0x3bb93b21
        0x3bbf7597
        0x3bc5cd57
        0x3bcc42b1
        0x3bd2d5f4
        0x3bd9876c
        0x3be05769
        0x3be74638
        0x3bee5427
        0x3bf58182
        0x3bfcce97
        0x3c021dda
        0x3c05e492
        0x3c09bb9a
        0x3c0da319
        0x3c119b35
        0x3c15a414
        0x3c19bddc
        0x3c1de8b4    # 0.009638f
        0x3c2224c1
        0x3c26722a
        0x3c2ad115
        0x3c2f41a7
        0x3c33c406
        0x3c385859
        0x3c3cfec5
        0x3c41b771
        0x3c468280
        0x3c4b601b
        0x3c505065
        0x3c555385
        0x3c5a69a1
        0x3c5f92dd
        0x3c64cf5f
        0x3c6a1f4d
        0x3c6f82cc
        0x3c74fa01
        0x3c7a8511
        0x3c801211
        0x3c82ebac
        0x3c85cf6d
        0x3c88bd66
        0x3c8bb5a8
        0x3c8eb848
        0x3c91c556
        0x3c94dce6
        0x3c97ff09
        0x3c9b2bd3
        0x3c9e6354
        0x3ca1a59f
        0x3ca4f2c7
        0x3ca84add
        0x3cabadf3
        0x3caf1c1b
        0x3cb29568
        0x3cb619ea
        0x3cb9a9b5
        0x3cbd44d8
        0x3cc0eb67
        0x3cc49d73    # 0.024000859f
        0x3cc85b0c
        0x3ccc2446
        0x3ccff930
        0x3cd3d9dd
        0x3cd7c65d
        0x3cdbbec3
        0x3cdfc31e
        0x3ce3d381
        0x3ce7effb
        0x3cec189e
        0x3cf04d7b
        0x3cf48ea3
        0x3cf8dc25
        0x3cfd3614
        0x3d00ce3f
        0x3d0307ba
        0x3d054784
        0x3d078da5
        0x3d09da24
        0x3d0c2d09
        0x3d0e865e
        0x3d10e628
        0x3d134c71
        0x3d15b940
        0x3d182c9d
        0x3d1aa690
        0x3d1d2720
        0x3d1fae55
        0x3d223c37
        0x3d24d0cd
        0x3d276c1e
        0x3d2a0e31
        0x3d2cb70f
        0x3d2f66bf
        0x3d321d47
        0x3d34daaf
        0x3d379efd
        0x3d3a6a3a
        0x3d3d3c6c
        0x3d401599
        0x3d42f5c9
        0x3d45dd03
        0x3d48cb4d
        0x3d4bc0ad
        0x3d4ebd2b
        0x3d51c0cd
        0x3d54cb99
        0x3d57dd96
        0x3d5af6c9
        0x3d5e173a
        0x3d613eef
        0x3d646ded
        0x3d67a43b
        0x3d6ae1de
        0x3d6e26dc
        0x3d71733c
        0x3d74c702
        0x3d782235
        0x3d7b84da
        0x3d7eeef7
        0x3d813048
        0x3d82ecd6
        0x3d84ad28
        0x3d867140
        0x3d883921
        0x3d8a04cd
        0x3d8bd447
        0x3d8da792
        0x3d8f7eaf
        0x3d9159a1
        0x3d93386a
        0x3d951b0d
        0x3d97018c
        0x3d98ebe8
        0x3d9ada25
        0x3d9ccc43
        0x3d9ec246
        0x3da0bc2f
        0x3da2b9ff
        0x3da4bbba
        0x3da6c161
        0x3da8caf4
        0x3daad878
        0x3dace9ec
        0x3daeff53
        0x3db118ae
        0x3db335ff
        0x3db55747
        0x3db77c88
        0x3db9a5c3
        0x3dbbd2fa    # 0.091711f
        0x3dbe042d
        0x3dc0395f
        0x3dc27290
        0x3dc4afc2
        0x3dc6f0f5
        0x3dc9362b
        0x3dcb7f64
        0x3dcdcca3
        0x3dd01de7
        0x3dd27331
        0x3dd4cc82
        0x3dd729dc
        0x3dd98b3e
        0x3ddbf0a9
        0x3dde5a1f
        0x3de0c79f
        0x3de3392a
        0x3de5aec0
        0x3de82862
        0x3deaa610
        0x3ded27cb
        0x3defad92
        0x3df23766
        0x3df4c546
        0x3df75734
        0x3df9ed2f
        0x3dfc8736
        0x3dff254a
        0x3e00e3b6
        0x3e0236cc
        0x3e038be9
        0x3e04e30b
        0x3e063c34
        0x3e079761
        0x3e08f494
        0x3e0a53cc
        0x3e0bb508
        0x3e0d1849
        0x3e0e7d8d
        0x3e0fe4d5
        0x3e114e20
        0x3e12b96e
        0x3e1426be
        0x3e159610
        0x3e170762
        0x3e187ab5
        0x3e19f009
        0x3e1b675b
        0x3e1ce0ac
        0x3e1e5bfb
        0x3e1fd947
        0x3e215890
        0x3e22d9d5
        0x3e245d14
        0x3e25e24e
        0x3e276981
        0x3e28f2ac
        0x3e2a7dce
        0x3e2c0ae8
        0x3e2d99f6
        0x3e2f2af9
        0x3e30bdf0
        0x3e3252d9
        0x3e33e9b3
        0x3e35827e
        0x3e371d37
        0x3e38b9df
        0x3e3a5873
        0x3e3bf8f2
        0x3e3d9b5b
        0x3e3f3fae
        0x3e40e5e8
        0x3e428e07    # 0.18999492f
        0x3e44380c
        0x3e45e3f4
        0x3e4791be
        0x3e494168
        0x3e4af2f1
        0x3e4ca658
        0x3e4e5b9a
        0x3e5012b6
        0x3e51cbab
        0x3e538677
        0x3e554318
        0x3e57018d
        0x3e58c1d3
        0x3e5a83ea
        0x3e5c47ce
        0x3e5e0d7f
        0x3e5fd4fb
        0x3e619e3f
        0x3e63694a
        0x3e65361a
        0x3e6704ad
        0x3e68d500
        0x3e6aa712
        0x3e6c7ae1
        0x3e6e506b
        0x3e7027ad
        0x3e7200a6
        0x3e73db53
        0x3e75b7b2
        0x3e7795c1
        0x3e79757d
        0x3e7b56e5
        0x3e7d39f6
        0x3e7f1ead
        0x3e808285
        0x3e817683
        0x3e826b52
        0x3e8360ef
        0x3e84575a
        0x3e854e91
        0x3e864692
        0x3e873f5d
        0x3e8838f0
        0x3e89334a
        0x3e8a2e6a
        0x3e8b2a4e
        0x3e8c26f5
        0x3e8d245e
        0x3e8e2287
        0x3e8f216f
        0x3e902114
        0x3e912176
        0x3e922292    # 0.28542f
        0x3e932468
        0x3e9426f5
        0x3e952a39
        0x3e962e31
        0x3e9732dd
        0x3e98383b
        0x3e993e4a
        0x3e9a4507
        0x3e9b4c72
        0x3e9c5489
        0x3e9d5d4a
        0x3e9e66b4
        0x3e9f70c5
        0x3ea07b7c
        0x3ea186d6
        0x3ea292d4
        0x3ea39f72
        0x3ea4acaf
        0x3ea5ba8a
        0x3ea6c901
        0x3ea7d812
        0x3ea8e7bb
        0x3ea9f7fc
        0x3eab08d2
        0x3eac1a3b
        0x3ead2c37
        0x3eae3ec2
        0x3eaf51dc
        0x3eb06583
        0x3eb179b4
        0x3eb28e6f
        0x3eb3a3b1
        0x3eb4b978
        0x3eb5cfc4
        0x3eb6e691
        0x3eb7fddf
        0x3eb915ab
        0x3eba2df4
        0x3ebb46b7
        0x3ebc5ff4
        0x3ebd79a8
        0x3ebe93d0
        0x3ebfae6d
        0x3ec0c97a
        0x3ec1e4f8    # 0.37870002f
        0x3ec300e3
        0x3ec41d3a
        0x3ec539fb
        0x3ec65724
        0x3ec774b3
        0x3ec892a6
        0x3ec9b0fb
        0x3ecacfb1
        0x3ecbeec5
        0x3ecd0e36
        0x3ece2e01
        0x3ecf4e25
        0x3ed06e9f
        0x3ed18f6d
        0x3ed2b08f
        0x3ed3d200
        0x3ed4f3c1
        0x3ed615ce
        0x3ed73825
        0x3ed85ac5
        0x3ed97dac
        0x3edaa0d7
        0x3edbc444
        0x3edce7f2
        0x3ede0bdf
        0x3edf3008
        0x3ee0546b
        0x3ee17906
        0x3ee29dd8
        0x3ee3c2dd
        0x3ee4e815
        0x3ee60d7d
        0x3ee73313
        0x3ee858d4
        0x3ee97ebf
        0x3eeaa4d3
        0x3eebcb0b
        0x3eecf167
        0x3eee17e5
        0x3eef3e82
        0x3ef0653c
        0x3ef18c12
        0x3ef2b300
        0x3ef3da05
        0x3ef50120
        0x3ef6284c
        0x3ef74f8a
        0x3ef876d6
        0x3ef99e2e
        0x3efac591
        0x3efbecfc
        0x3efd146d
        0x3efe3be2
        0x3eff6359
        0x3f004567
        0x3f00d921
        0x3f016cd9
        0x3f02008e
        0x3f02943e
        0x3f0327e8
        0x3f03bb8c
        0x3f044f29
        0x3f04e2bd
        0x3f057647
        0x3f0609c6
        0x3f069d3a
        0x3f0730a1
        0x3f07c3fa
        0x3f085744
        0x3f08ea7e
        0x3f097da6
        0x3f0a10bd
        0x3f0aa3c1
        0x3f0b36b0
        0x3f0bc98a
        0x3f0c5c4e
        0x3f0ceefb
        0x3f0d818f
        0x3f0e1409
        0x3f0ea669
        0x3f0f38ae
        0x3f0fcad6
        0x3f105ce1
        0x3f10eecc
        0x3f118099
        0x3f121244
        0x3f12a3ce
        0x3f133535
        0x3f13c678
        0x3f145796
        0x3f14e88f
        0x3f157961
        0x3f160a0b
        0x3f169a8c
        0x3f172ae3
        0x3f17bb0f
        0x3f184b10
        0x3f18dae3
        0x3f196a89
        0x3f19fa00
        0x3f1a8947
        0x3f1b185d
        0x3f1ba741
        0x3f1c35f3
        0x3f1cc470
        0x3f1d52b9
        0x3f1de0cc
        0x3f1e6ea9
        0x3f1efc4e
        0x3f1f89ba
        0x3f2016ed
        0x3f20a3e5
        0x3f2130a1
        0x3f21bd21
        0x3f224964
        0x3f22d569
        0x3f23612e
        0x3f23ecb3
        0x3f2477f7
        0x3f2502f9
        0x3f258db8
        0x3f261833
        0x3f26a26a
        0x3f272c5a
        0x3f27b605
        0x3f283f67
        0x3f28c882
        0x3f295153
        0x3f29d9da
        0x3f2a6217
        0x3f2aea07
        0x3f2b71ab
        0x3f2bf901
        0x3f2c8009
        0x3f2d06c1
        0x3f2d8d2a
        0x3f2e1341
        0x3f2e9907
        0x3f2f1e7a
        0x3f2fa39a
        0x3f302865
        0x3f30acdc
        0x3f3130fd
        0x3f31b4c7
        0x3f32383a
        0x3f32bb54
        0x3f333e16
        0x3f33c07d
        0x3f34428b
        0x3f34c43d
        0x3f354593
        0x3f35c68c
        0x3f364727
        0x3f36c765
        0x3f374743
        0x3f37c6c2
        0x3f3845e0
        0x3f38c49d
        0x3f3942f9
        0x3f39c0f1
        0x3f3a3e87
        0x3f3abbb8
        0x3f3b3885
        0x3f3bb4ed
        0x3f3c30ef
        0x3f3cac8a
        0x3f3d27be
        0x3f3da28a
        0x3f3e1ced
        0x3f3e96e8
        0x3f3f1078
        0x3f3f899e
        0x3f40025a
        0x3f407aa9
        0x3f40f28d
        0x3f416a03
        0x3f41e10c
        0x3f4257a8
        0x3f42cdd4
        0x3f434392
        0x3f43b8e0
        0x3f442dbe
        0x3f44a22b
        0x3f451627
        0x3f4589b2
        0x3f45fcca
        0x3f466f6f
        0x3f46e1a1
        0x3f47535f
        0x3f47c4a9
        0x3f48357f
        0x3f48a5df
        0x3f4915c9
        0x3f49853d
        0x3f49f43b
        0x3f4a62c2
        0x3f4ad0d2
        0x3f4b3e69
        0x3f4bab88
        0x3f4c182f
        0x3f4c845d
        0x3f4cf011
        0x3f4d5b4b
        0x3f4dc60b
        0x3f4e3051
        0x3f4e9a1c
        0x3f4f036b
        0x3f4f6c3f
        0x3f4fd497
        0x3f503c72
        0x3f50a3d1    # 0.81499964f
        0x3f510ab3
        0x3f517118
        0x3f51d6ff
        0x3f523c68
        0x3f52a153
        0x3f5305c0
        0x3f5369af
        0x3f53cd1e
        0x3f54300e
        0x3f54927f
        0x3f54f471
        0x3f5555e2
        0x3f55b6d4
        0x3f561745
        0x3f567736
        0x3f56d6a6
        0x3f573595
        0x3f579403
        0x3f57f1f0
        0x3f584f5c
        0x3f58ac46
        0x3f5908af
        0x3f596496
        0x3f59bffb
        0x3f5a1ade
        0x3f5a753e
        0x3f5acf1d
        0x3f5b2879
        0x3f5b8153
        0x3f5bd9aa
        0x3f5c317f
        0x3f5c88d1
        0x3f5cdfa0
        0x3f5d35ed
        0x3f5d8bb7
        0x3f5de0fe
        0x3f5e35c2
        0x3f5e8a03
        0x3f5eddc1
        0x3f5f30fd
        0x3f5f83b5
        0x3f5fd5eb
        0x3f60279e
        0x3f6078ce
        0x3f60c97b
        0x3f6119a6
        0x3f61694e
        0x3f61b873
        0x3f620715
        0x3f625535
        0x3f62a2d3    # 0.885297f
        0x3f62efee
        0x3f633c87
        0x3f63889e
        0x3f63d433
        0x3f641f46
        0x3f6469d7
        0x3f64b3e6
        0x3f64fd74
        0x3f654681
        0x3f658f0c
        0x3f65d716
        0x3f661ea0
        0x3f6665a8    # 0.89998865f
        0x3f66ac30
        0x3f66f238
        0x3f6737bf
        0x3f677cc7
        0x3f67c14e
        0x3f680556
        0x3f6848df
        0x3f688be9
        0x3f68ce74
        0x3f691080
        0x3f69520e
        0x3f69931d
        0x3f69d3af
        0x3f6a13c3
        0x3f6a535a
        0x3f6a9274
        0x3f6ad111
        0x3f6b0f31
        0x3f6b4cd5
        0x3f6b89fe
        0x3f6bc6ab    # 0.9210002f
        0x3f6c02dc
        0x3f6c3e93
        0x3f6c79cf
        0x3f6cb490
        0x3f6ceed8
        0x3f6d28a6
        0x3f6d61fb
        0x3f6d9ad7
        0x3f6dd33b
        0x3f6e0b26
        0x3f6e429a
        0x3f6e7996
        0x3f6eb01b
        0x3f6ee629
        0x3f6f1bc2
        0x3f6f50e4
        0x3f6f8591
        0x3f6fb9c9
        0x3f6fed8c
        0x3f7020db
        0x3f7053b6
        0x3f70861e
        0x3f70b813
        0x3f70e996
        0x3f711aa6
        0x3f714b45
        0x3f717b73
        0x3f71ab30
        0x3f71da7c
        0x3f720959
        0x3f7237c7
        0x3f7265c6
        0x3f729357
        0x3f72c079
        0x3f72ed2f
        0x3f731977
        0x3f734553
        0x3f7370c3
        0x3f739bc8
        0x3f73c662
        0x3f73f091
        0x3f741a57
        0x3f7443b3
        0x3f746ca6
        0x3f749531
        0x3f74bd55
        0x3f74e511
        0x3f750c66
        0x3f753355
        0x3f7559de
        0x3f758003
        0x3f75a5c2
        0x3f75cb1e
        0x3f75f016
        0x3f7614ab
        0x3f7638de
        0x3f765caf
        0x3f76801f
        0x3f76a32e
        0x3f76c5dd
        0x3f76e82c
        0x3f770a1c
        0x3f772bae
        0x3f774ce2
        0x3f776db9
        0x3f778e33
        0x3f77ae51
        0x3f77ce13
        0x3f77ed7a
        0x3f780c87
        0x3f782b3a
        0x3f784994
        0x3f786795
        0x3f78853e
        0x3f78a290
        0x3f78bf8b
        0x3f78dc2f
        0x3f78f87e
        0x3f791478
        0x3f79301d
        0x3f794b6f
        0x3f79666d
        0x3f798118
        0x3f799b72
        0x3f79b57a
        0x3f79cf31
        0x3f79e897
        0x3f7a01ae
        0x3f7a1a76
        0x3f7a32ef
        0x3f7a4b1b
        0x3f7a62f9
        0x3f7a7a8a
        0x3f7a91d0
        0x3f7aa8ca
        0x3f7abf79
        0x3f7ad5de
        0x3f7aebf9
        0x3f7b01cb
        0x3f7b1754
        0x3f7b2c96
        0x3f7b4190
        0x3f7b5644
        0x3f7b6ab2
        0x3f7b7eda
        0x3f7b92be
        0x3f7ba65d
        0x3f7bb9b8
        0x3f7bccd0
        0x3f7bdfa6
        0x3f7bf23a
        0x3f7c048d
        0x3f7c169f
        0x3f7c2871
        0x3f7c3a03
        0x3f7c4b57
        0x3f7c5c6c
        0x3f7c6d43
        0x3f7c7ddd
        0x3f7c8e3b
        0x3f7c9e5c
        0x3f7cae43
        0x3f7cbdee
        0x3f7ccd5f
        0x3f7cdc96
        0x3f7ceb95
        0x3f7cfa5a
        0x3f7d08e8
        0x3f7d173e
        0x3f7d255e
        0x3f7d3347
        0x3f7d40fa
        0x3f7d4e79
        0x3f7d5bc3
        0x3f7d68d8
        0x3f7d75bb
        0x3f7d826a
        0x3f7d8ee7
        0x3f7d9b32
        0x3f7da74c
        0x3f7db335
        0x3f7dbeee
        0x3f7dca77
        0x3f7dd5d1
        0x3f7de0fc
        0x3f7debfa
        0x3f7df6c9
        0x3f7e016c
        0x3f7e0be3
        0x3f7e162d
        0x3f7e204c
        0x3f7e2a40
        0x3f7e3409
        0x3f7e3da9
        0x3f7e471f
        0x3f7e506c
        0x3f7e5991
        0x3f7e628e
        0x3f7e6b63
        0x3f7e7412
        0x3f7e7c9a
        0x3f7e84fc
        0x3f7e8d39
        0x3f7e9550
        0x3f7e9d44
        0x3f7ea513
        0x3f7eacbe
        0x3f7eb446
        0x3f7ebbac
        0x3f7ec2ef
        0x3f7eca11
        0x3f7ed112
        0x3f7ed7f1
        0x3f7edeb0
        0x3f7ee550
        0x3f7eebcf
        0x3f7ef230
        0x3f7ef872
        0x3f7efe96
        0x3f7f049b
        0x3f7f0a84
        0x3f7f1050
        0x3f7f15ff
        0x3f7f1b92
        0x3f7f2109
        0x3f7f2665
        0x3f7f2ba6
        0x3f7f30cc
        0x3f7f35d9    # 0.9969154f
        0x3f7f3acb
        0x3f7f3fa5
        0x3f7f4465
        0x3f7f490d
        0x3f7f4d9c
        0x3f7f5214
        0x3f7f5674    # 0.9974129f
        0x3f7f5abd
        0x3f7f5ef0
        0x3f7f630c
        0x3f7f6712
        0x3f7f6b02
        0x3f7f6edd
        0x3f7f72a3
        0x3f7f7655
        0x3f7f79f2
        0x3f7f7d7b    # 0.99800843f
        0x3f7f80f1
        0x3f7f8453
        0x3f7f87a3
        0x3f7f8adf
        0x3f7f8e0a
        0x3f7f9122
        0x3f7f9428
        0x3f7f971e
        0x3f7f9a02
        0x3f7f9cd5
        0x3f7f9f98
        0x3f7fa24a
        0x3f7fa4ed
        0x3f7fa780
        0x3f7faa03
        0x3f7fac78
        0x3f7faede
        0x3f7fb135
        0x3f7fb37e
        0x3f7fb5b9
        0x3f7fb7e6
        0x3f7fba05
        0x3f7fbc18
        0x3f7fbe1d
        0x3f7fc016
        0x3f7fc202
        0x3f7fc3e2
        0x3f7fc5b6
        0x3f7fc77e
        0x3f7fc93b
        0x3f7fcaec
        0x3f7fcc93
        0x3f7fce2e
        0x3f7fcfbf
        0x3f7fd145
        0x3f7fd2c1
        0x3f7fd434
        0x3f7fd59c
        0x3f7fd6fb
        0x3f7fd850
        0x3f7fd99c
        0x3f7fdae0
        0x3f7fdc1a
        0x3f7fdd4c
        0x3f7fde75
        0x3f7fdf97
        0x3f7fe0b0
        0x3f7fe1c1
        0x3f7fe2ca
        0x3f7fe3cc
        0x3f7fe4c7
        0x3f7fe5ba
        0x3f7fe6a7
        0x3f7fe78c
        0x3f7fe86b
        0x3f7fe943
        0x3f7fea15
        0x3f7feae1
        0x3f7feba6
        0x3f7fec65
        0x3f7fed1f
        0x3f7fedd3
        0x3f7fee82
        0x3f7fef2b
        0x3f7fefce
        0x3f7ff06d
        0x3f7ff107
        0x3f7ff19b
        0x3f7ff22b
        0x3f7ff2b7
        0x3f7ff33d
        0x3f7ff3c0
        0x3f7ff43e
        0x3f7ff4b8
        0x3f7ff52e
        0x3f7ff5a0
        0x3f7ff60e
        0x3f7ff678
        0x3f7ff6df
        0x3f7ff742
        0x3f7ff7a1
        0x3f7ff7fe
        0x3f7ff857
        0x3f7ff8ac
        0x3f7ff8ff
        0x3f7ff94f
        0x3f7ff99c    # 0.9999025f
        0x3f7ff9e6    # 0.9999069f
        0x3f7ffa2d    # 0.9999111f
        0x3f7ffa72    # 0.99991524f
        0x3f7ffab4    # 0.9999192f
        0x3f7ffaf3    # 0.99992293f
        0x3f7ffb31    # 0.9999266f
        0x3f7ffb6b    # 0.9999301f
        0x3f7ffba4    # 0.9999335f
        0x3f7ffbda    # 0.9999367f
        0x3f7ffc0e    # 0.9999398f
        0x3f7ffc40    # 0.9999428f
        0x3f7ffc70    # 0.99994564f
        0x3f7ffc9e    # 0.9999484f
        0x3f7ffcca    # 0.999951f
        0x3f7ffcf5    # 0.99995357f
        0x3f7ffd1d    # 0.99995595f
        0x3f7ffd44    # 0.9999583f
        0x3f7ffd69    # 0.9999605f
        0x3f7ffd8d    # 0.9999626f
        0x3f7ffdaf    # 0.99996465f
        0x3f7ffdd0    # 0.9999666f
        0x3f7ffdef    # 0.99996847f
        0x3f7ffe0d    # 0.99997026f
        0x3f7ffe29    # 0.9999719f
        0x3f7ffe44    # 0.99997354f
        0x3f7ffe5e    # 0.9999751f
        0x3f7ffe77    # 0.9999766f
        0x3f7ffe8e    # 0.99997795f
        0x3f7ffea5    # 0.9999793f
        0x3f7ffeba    # 0.99998057f
        0x3f7ffece    # 0.99998176f
        0x3f7ffee2    # 0.99998295f
        0x3f7ffef4    # 0.999984f
        0x3f7fff05    # 0.99998504f
        0x3f7fff16    # 0.99998605f
        0x3f7fff26    # 0.999987f
        0x3f7fff34    # 0.99998784f
        0x3f7fff42    # 0.9999887f
        0x3f7fff50    # 0.9999895f
        0x3f7fff5c    # 0.9999902f
        0x3f7fff68    # 0.99999094f
        0x3f7fff73    # 0.9999916f
        0x3f7fff7e    # 0.99999225f
        0x3f7fff88    # 0.99999285f
        0x3f7fff91    # 0.9999934f
        0x3f7fff9a    # 0.9999939f
        0x3f7fffa3    # 0.99999446f
        0x3f7fffaa
        0x3f7fffb2    # 0.99999535f
        0x3f7fffb9    # 0.99999577f
        0x3f7fffbf    # 0.9999961f
        0x3f7fffc5    # 0.9999965f
        0x3f7fffca    # 0.9999968f
        0x3f7fffd0    # 0.99999714f
        0x3f7fffd5
        0x3f7fffd9    # 0.9999977f
        0x3f7fffdd    # 0.9999979f
        0x3f7fffe1    # 0.99999815f
        0x3f7fffe5    # 0.9999984f
        0x3f7fffe8    # 0.99999857f
        0x3f7fffeb    # 0.99999875f
        0x3f7fffee    # 0.9999989f
        0x3f7ffff0    # 0.99999905f
        0x3f7ffff3    # 0.9999992f
        0x3f7ffff5    # 0.99999934f
        0x3f7ffff7    # 0.99999946f
        0x3f7ffff8    # 0.9999995f
        0x3f7ffffa    # 0.99999964f
        0x3f7ffffb    # 0.9999997f
        0x3f7ffffc    # 0.99999976f
        0x3f7ffffd    # 0.9999998f
        0x3f7ffffe    # 0.9999999f
        0x3f7fffff    # 0.99999994f
    .end array-data

    :array_1
    .array-data 4
        0x3837b147
        0x38f8e089
        0x3971ec82
        0x39cc3228
        0x3a1ecf67
        0x3a69d4e7
        0x3aa5607b
        0x3ae2c6f4
        0x3b17a699
        0x3b46aa6f
        0x3b7fb8c8
        0x3ba219f1
        0x3bcacad0
        0x3bfab72d
        0x3c1958d7
        0x3c39cb44
        0x3c5f2531
        0x3c84ee44
        0x3c9d3507
        0x3cb8a44e
        0x3cd77a1a
        0x3cf9f48c
        0x3d1028af
        0x3d2566af
        0x3d3cd1ee
        0x3d56870d
        0x3d72a159
        0x3d889d3f
        0x3d99351e
        0x3dab230e
        0x3dbe7092
        0x3dd325c9
        0x3de9494a
        0x3e007004
        0x3e0cf697
        0x3e1a3907
        0x3e2836ff
        0x3e36ef28
        0x3e465f1f
        0x3e568370
        0x3e675790
        0x3e78d5e2
        0x3e857bda
        0x3e8edaa1
        0x3e9882e4
        0x3ea26fbc
        0x3eac9bcc
        0x3eb70144
        0x3ec199ea
        0x3ecc5f23
        0x3ed749fe
        0x3ee25340
        0x3eed736e
        0x3ef8a2de
        0x3f01ece0
        0x3f078819
        0x3f0d1f24
        0x3f12ae10
        0x3f1830f6
        0x3f1da402
        0x3f23037a
        0x3f284bc5
        0x3f2d7972
        0x3f32893b
        0x3f377811
        0x3f3c431c
        0x3f40e7c3
        0x3f4563af
        0x3f49b4cf
        0x3f4dd95a
        0x3f51cfd3
        0x3f559709
        0x3f592e18
        0x3f5c9469
        0x3f5fc9b2
        0x3f62cdf2
        0x3f65a171
        0x3f6844bd
        0x3f6ab8a3
        0x3f6cfe30
        0x3f6f16a6
        0x3f71037d
        0x3f72c659
        0x3f746104
        0x3f75d56a
        0x3f772592
        0x3f785396
        0x3f7961a0
        0x3f7a51de
        0x3f7b2683
        0x3f7be1be
        0x3f7c85b2
        0x3f7d1477
        0x3f7d9013
        0x3f7dfa73
        0x3f7e5570
        0x3f7ea2c3
        0x3f7ee40c
        0x3f7f1aca
        0x3f7f485d
        0x3f7f6e07
        0x3f7f8ceb
        0x3f7fa60d
        0x3f7fba54
        0x3f7fca8c
        0x3f7fd766
        0x3f7fe17c
        0x3f7fe953
        0x3f7fef5a
        0x3f7ff3ee
        0x3f7ff75f
        0x3f7ff9ec    # 0.99990726f
        0x3f7ffbc9    # 0.9999357f
        0x3f7ffd21    # 0.9999562f
        0x3f7ffe15    # 0.99997073f
        0x3f7ffebf    # 0.99998087f
        0x3f7fff33    # 0.9999878f
        0x3f7fff80    # 0.9999924f
        0x3f7fffb3    # 0.9999954f
        0x3f7fffd3    # 0.9999973f
        0x3f7fffe7    # 0.9999985f
        0x3f7ffff3    # 0.9999992f
        0x3f7ffff9    # 0.9999996f
        0x3f7ffffd    # 0.9999998f
        0x3f7fffff    # 0.99999994f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x399e6aba
        0x39e96d51
        0x3a14c3ee
        0x3a3295af
        0x3a4f5e72
        0x3a6bb5fa
        0x3a83f9e2
        0x3a9227bd
        0x3aa07787
        0x3aaef6ed
        0x3abdb034
        0x3accab61
        0x3adbeee4
        0x3aeb800f
        0x3afb6361
        0x3b05ce5f
        0x3b0e17c7
        0x3b168f70
        0x3b1f36bd
        0x3b280ef4
        0x3b311941
        0x3b3a56c3
        0x3b43c883
        0x3b4d6f83
        0x3b574cb8
        0x3b61610e
        0x3b6bad69
        0x3b7632ab
        0x3b8078d5
        0x3b85f5a0
        0x3b8b901d
        0x3b9148b4
        0x3b971fcb
        0x3b9d15c7
        0x3ba32b0b
        0x3ba95ff9
        0x3bafb4f4
        0x3bb62a5c
        0x3bbcc093
        0x3bc377f8
        0x3bca50eb
        0x3bd14bcb
        0x3bd868f7
        0x3bdfa8ce
        0x3be70bad
        0x3bee91f3
        0x3bf63bfe
        0x3bfe0a2c
        0x3c02fe6c
        0x3c070a31
        0x3c0b2893
        0x3c0f59c1
        0x3c139de8
        0x3c17f538
        0x3c1c5fde
        0x3c20de09
        0x3c256fe7
        0x3c2a15a6
        0x3c2ecf75
        0x3c339d80
        0x3c387ff7
        0x3c3d7707
        0x3c4282de
        0x3c47a3aa
        0x3c4cd998
        0x3c5224d6
        0x3c578592
        0x3c5cfbfa
        0x3c62883a
        0x3c682a81
        0x3c6de2fb
        0x3c73b1d6
        0x3c79973f
        0x3c7f9363
        0x3c82d337
        0x3c85e848
        0x3c8908fa
        0x3c8c3562
        0x3c8f6d99
        0x3c92b1b3    # 0.017907f
        0x3c9601c8
        0x3c995ded
        0x3c9cc638
        0x3ca03ac0
        0x3ca3bb9a
        0x3ca748dc
        0x3caae29d
        0x3cae88f2
        0x3cb23bf0
        0x3cb5fbae
        0x3cb9c840
        0x3cbda1bd
        0x3cc1883a
        0x3cc57bcc
        0x3cc97c89
        0x3ccd8a85
        0x3cd1a5d6
        0x3cd5ce91
        0x3cda04ca
        0x3cde4897
        0x3ce29a0b
        0x3ce6f93d
        0x3ceb6640
        0x3cefe129
        0x3cf46a0c
        0x3cf900fd
        0x3cfda610
        0x3d012cad
        0x3d038d77
        0x3d05f570
        0x3d0864a2
        0x3d0adb16
        0x3d0d58d7
        0x3d0fddee
        0x3d126a64
        0x3d14fe44
        0x3d179995
        0x3d1a3c63
        0x3d1ce6b6
        0x3d1f9897
        0x3d225210
        0x3d25132a
        0x3d27dbed
        0x3d2aac63
        0x3d2d8495
        0x3d30648b
        0x3d334c4e
        0x3d363be7
        0x3d39335e
        0x3d3c32bc
        0x3d3f3a09
        0x3d42494e
        0x3d456093
        0x3d487fe0
        0x3d4ba73d
        0x3d4ed6b2
        0x3d520e47
        0x3d554e04
        0x3d5895f0
        0x3d5be613
        0x3d5f3e76
        0x3d629f1e
        0x3d660814
        0x3d69795f    # 0.057000514f
        0x3d6cf305
        0x3d70750f
        0x3d73ff82
        0x3d779267
        0x3d7b2dc3
        0x3d7ed19e
        0x3d813efe
        0x3d831974
        0x3d84f832
        0x3d86db3c
        0x3d88c295
        0x3d8aae41
        0x3d8c9e41
        0x3d8e9299
        0x3d908b4d
        0x3d92885d
        0x3d9489cf
        0x3d968fa3
        0x3d9899dd
        0x3d9aa87f
        0x3d9cbb8c
        0x3d9ed306
        0x3da0eef0
        0x3da30f4c
        0x3da5341c
        0x3da75d63
        0x3da98b22
        0x3dabbd5c
        0x3dadf413
        0x3db02f49
        0x3db26f00
        0x3db4b339
        0x3db6fbf6
        0x3db9493a
        0x3dbb9b05
        0x3dbdf15a
        0x3dc04c3a
        0x3dc2aba6
        0x3dc50fa0
        0x3dc77829
        0x3dc9e542
        0x3dcc56ed
        0x3dcecd2b
        0x3dd147fd
        0x3dd3c763
        0x3dd64b5f
        0x3dd8d3f2
        0x3ddb611d
        0x3dddf2e0
        0x3de0893b
        0x3de32430
        0x3de5c3c0
        0x3de867e9
        0x3deb10ae
        0x3dedbe0e
        0x3df07009
        0x3df326a0
        0x3df5e1d2
        0x3df8a1a1
        0x3dfb660b
        0x3dfe2f11
        0x3e007e59
        0x3e01e777
        0x3e0352e3
        0x3e04c09c
        0x3e0630a2
        0x3e07a2f5
        0x3e091794
        0x3e0a8e80
        0x3e0c07b7
        0x3e0d8339
        0x3e0f0106
        0x3e10811e
        0x3e12037f
        0x3e13882a
        0x3e150f1d
        0x3e169859
        0x3e1823db
        0x3e19b1a5
        0x3e1b41b4
        0x3e1cd408
        0x3e1e68a1
        0x3e1fff7d
        0x3e21989b
        0x3e2333fb
        0x3e24d19c
        0x3e26717c
        0x3e28139a
        0x3e29b7f6
        0x3e2b5e8f    # 0.1673529f
        0x3e2d0762
        0x3e2eb26f
        0x3e305fb5
        0x3e320f32
        0x3e33c0e6
        0x3e3574ce
        0x3e372ae9
        0x3e38e336
        0x3e3a9db3
        0x3e3c5a5f
        0x3e3e1939
        0x3e3fda3e
        0x3e419d6e
        0x3e4362c5
        0x3e452a44
        0x3e46f3e7
        0x3e48bfae    # 0.1960437f
        0x3e4a8d96
        0x3e4c5d9e
        0x3e4e2fc3
        0x3e500404
        0x3e51da5e
        0x3e53b2d1
        0x3e558d59
        0x3e5769f4
        0x3e5948a2
        0x3e5b295e
        0x3e5d0c28
        0x3e5ef0fc
        0x3e60d7d9
        0x3e62c0bd
        0x3e64aba4
        0x3e66988e
        0x3e688776
        0x3e6a785b
        0x3e6c6b3a
        0x3e6e6012
        0x3e7056de
        0x3e724f9d
        0x3e744a4c
        0x3e7646e8
        0x3e78456f
        0x3e7a45dd
        0x3e7c4831
        0x3e7e4c67
        0x3e80293e
        0x3e812d37
        0x3e82321d
        0x3e8337ee
        0x3e843ea9
        0x3e85464c
        0x3e864ed6
        0x3e875845
        0x3e886298
        0x3e896dcd
        0x3e8a79e3
        0x3e8b86d8
        0x3e8c94aa
        0x3e8da357
        0x3e8eb2de
        0x3e8fc33e
        0x3e90d475
        0x3e91e680
        0x3e92f95e
        0x3e940d0e
        0x3e95218e
        0x3e9636db
        0x3e974cf5
        0x3e9863d9
        0x3e997b85
        0x3e9a93f8
        0x3e9bad30
        0x3e9cc72b
        0x3e9de1e6
        0x3e9efd61
        0x3ea01999
        0x3ea1368d
        0x3ea2543a
        0x3ea3729e
        0x3ea491b8
        0x3ea5b185    # 0.32362f
        0x3ea6d204
        0x3ea7f332
        0x3ea9150e
        0x3eaa3795
        0x3eab5ac5
        0x3eac7e9d
        0x3eada31a
        0x3eaec83a
        0x3eafedfb
        0x3eb1145b
        0x3eb23b58
        0x3eb362f0
        0x3eb48b20
        0x3eb5b3e6
        0x3eb6dd41
        0x3eb8072d
        0x3eb931aa
        0x3eba5cb4
        0x3ebb8849
        0x3ebcb467
        0x3ebde10c
        0x3ebf0e36
        0x3ec03be2
        0x3ec16a0f
        0x3ec298b9
        0x3ec3c7de
        0x3ec4f77d
        0x3ec62793
        0x3ec7581d
        0x3ec88919
        0x3ec9ba86
        0x3ecaec5f
        0x3ecc1ea4
        0x3ecd5152
        0x3ece8466
        0x3ecfb7de
        0x3ed0ebb8
        0x3ed21ff1    # 0.41039994f
        0x3ed35487
        0x3ed48977
        0x3ed5bebf
        0x3ed6f45d
        0x3ed82a4e
        0x3ed9608f
        0x3eda971f
        0x3edbcdfa
        0x3edd051e
        0x3ede3c8a
        0x3edf7439
        0x3ee0ac2b
        0x3ee1e45b
        0x3ee31cc9
        0x3ee45571
        0x3ee58e50
        0x3ee6c765    # 0.45074f
        0x3ee800ad
        0x3ee93a25
        0x3eea73ca
        0x3eebad9b
        0x3eece795
        0x3eee21b4
        0x3eef5bf8
        0x3ef0965c
        0x3ef1d0de
        0x3ef30b7d
        0x3ef44635
        0x3ef58104    # 0.47949994f
        0x3ef6bbe7
        0x3ef7f6dc
        0x3ef931e0
        0x3efa6cf1
        0x3efba80b
        0x3efce32d
        0x3efe1e54
        0x3eff597d
        0x3f004a53
        0x3f00e7e6
        0x3f018577
        0x3f022303
        0x3f02c08a
        0x3f035e0b
        0x3f03fb83
        0x3f0498f3
        0x3f053658
        0x3f05d3b2
        0x3f0670fe
        0x3f070e3c
        0x3f07ab6b
        0x3f084889
        0x3f08e595
        0x3f09828d
        0x3f0a1f71
        0x3f0abc3f
        0x3f0b58f5
        0x3f0bf594
        0x3f0c9218
        0x3f0d2e81
        0x3f0dcacf
        0x3f0e66fe
        0x3f0f030f
        0x3f0f9f00
        0x3f103acf
        0x3f10d67c
        0x3f117205
        0x3f120d69
        0x3f12a8a6
        0x3f1343bc
        0x3f13deaa
        0x3f14796d
        0x3f151405
        0x3f15ae70
        0x3f1648ad
        0x3f16e2bc
        0x3f177c9a
        0x3f181647
        0x3f18afc2
        0x3f194908
        0x3f19e219
        0x3f1a7af4
        0x3f1b1398
        0x3f1bac03
        0x3f1c4434
        0x3f1cdc2a
        0x3f1d73e4
        0x3f1e0b61
        0x3f1ea29f
        0x3f1f399d
        0x3f1fd05a
        0x3f2066d5
        0x3f20fd0d
        0x3f219301
        0x3f2228af
        0x3f22be17
        0x3f235336
        0x3f23e80d
        0x3f247c9a
        0x3f2510dc
        0x3f25a4d1
        0x3f263879
        0x3f26cbd2
        0x3f275edc
        0x3f27f196
        0x3f2883fe
        0x3f291612
        0x3f29a7d3
        0x3f2a393f
        0x3f2aca56
        0x3f2b5b15
        0x3f2beb7c
        0x3f2c7b8a
        0x3f2d0b3d
        0x3f2d9a96
        0x3f2e2992
        0x3f2eb832
        0x3f2f4673
        0x3f2fd455
        0x3f3061d6
        0x3f30eef7
        0x3f317bb6
        0x3f320811
        0x3f329409
        0x3f331f9b
        0x3f33aac8
        0x3f34358d
        0x3f34bfeb
        0x3f3549e1
        0x3f35d36c
        0x3f365c8e
        0x3f36e543
        0x3f376d8d
        0x3f37f569
        0x3f387cd8
        0x3f3903d7
        0x3f398a67
        0x3f3a1086
        0x3f3a9634
        0x3f3b1b70
        0x3f3ba038
        0x3f3c248d
        0x3f3ca86d
        0x3f3d2bd7
        0x3f3daecc
        0x3f3e3149
        0x3f3eb34f
        0x3f3f34dc
        0x3f3fb5f0
        0x3f403689
        0x3f40b6a9
        0x3f41364c
        0x3f41b574
        0x3f42341e
        0x3f42b24c
        0x3f432ffa
        0x3f43ad2b
        0x3f4429db
        0x3f44a60b
        0x3f4521bb
        0x3f459ce9
        0x3f461794
        0x3f4691be
        0x3f470b63
        0x3f478485
        0x3f47fd23
        0x3f48753b
        0x3f48ecce
        0x3f4963da
        0x3f49da60
        0x3f4a505f
        0x3f4ac5d6
        0x3f4b3ac4
        0x3f4baf2a
        0x3f4c2306
        0x3f4c9659
        0x3f4d0921
        0x3f4d7b5f
        0x3f4ded11
        0x3f4e5e38
        0x3f4eced3
        0x3f4f3ee2
        0x3f4fae63
        0x3f501d57
        0x3f508bbe
        0x3f50f996
        0x3f5166e0
        0x3f51d39c
        0x3f523fc8
        0x3f52ab65
        0x3f531671
        0x3f5380ee
        0x3f53eada
        0x3f545436
        0x3f54bd01
        0x3f55253a
        0x3f558ce2
        0x3f55f3f8
        0x3f565a7b
        0x3f56c06d
        0x3f5725cc
        0x3f578a98
        0x3f57eed1
        0x3f585277
        0x3f58b58a
        0x3f591809
        0x3f5979f5
        0x3f59db4d
        0x3f5a3c11
        0x3f5a9c40
        0x3f5afbdc
        0x3f5b5ae3
        0x3f5bb956
        0x3f5c1734
        0x3f5c747d
        0x3f5cd132
        0x3f5d2d52
        0x3f5d88dd
        0x3f5de3d4
        0x3f5e3e35
        0x3f5e9802
        0x3f5ef139
        0x3f5f49dc
        0x3f5fa1ea
        0x3f5ff963
        0x3f605047
        0x3f60a696
        0x3f60fc51
        0x3f615176
        0x3f61a607
        0x3f61fa04
        0x3f624d6c
        0x3f62a03f
        0x3f62f27f
        0x3f63442a
        0x3f639541
        0x3f63e5c4
        0x3f6435b3
        0x3f64850e
        0x3f64d3d6
        0x3f65220b
        0x3f656fad
        0x3f65bcbc
        0x3f660938
        0x3f665521
        0x3f66a078
        0x3f66eb3d
        0x3f673571
        0x3f677f12
        0x3f67c822
        0x3f6810a1
        0x3f685890
        0x3f689fed
        0x3f68e6bb
        0x3f692cf8
        0x3f6972a6
        0x3f69b7c4
        0x3f69fc53
        0x3f6a4054
        0x3f6a83c6
        0x3f6ac6aa
        0x3f6b0901
        0x3f6b4aca
        0x3f6b8c06
        0x3f6bccb6
        0x3f6c0cd9
        0x3f6c4c71
        0x3f6c8b7d
        0x3f6cc9fe
        0x3f6d07f4
        0x3f6d4561
        0x3f6d8243
        0x3f6dbe9c
        0x3f6dfa6d
        0x3f6e35b5
        0x3f6e7075
        0x3f6eaaad
        0x3f6ee45f
        0x3f6f1d89
        0x3f6f562e
        0x3f6f8e4e
        0x3f6fc5e8
        0x3f6ffcfd
        0x3f70338f
        0x3f70699d
        0x3f709f28
        0x3f70d430
        0x3f7108b6
        0x3f713cbb
        0x3f71703f
        0x3f71a343
        0x3f71d5c7
        0x3f7207cc
        0x3f723952
        0x3f726a5a
        0x3f729ae5
        0x3f72caf2
        0x3f72fa84
        0x3f732999
        0x3f735834
        0x3f738654
        0x3f73b3fa
        0x3f73e126
        0x3f740dda
        0x3f743a16
        0x3f7465db
        0x3f749129
        0x3f74bc00
        0x3f74e663
        0x3f751050
        0x3f7539c9
        0x3f7562ce
        0x3f758b61
        0x3f75b381
        0x3f75db30
        0x3f76026e
        0x3f76293b
        0x3f764f99
        0x3f767588
        0x3f769b09
        0x3f76c01c
        0x3f76e4c2
        0x3f7708fd
        0x3f772ccb
        0x3f77502f
        0x3f777329
        0x3f7795ba
        0x3f77b7e2
        0x3f77d9a2
        0x3f77fafa
        0x3f781bec
        0x3f783c78
        0x3f785c9f
        0x3f787c62
        0x3f789bc1
        0x3f78babd    # 0.9715994f
        0x3f78d957
        0x3f78f78f
        0x3f791566
        0x3f7932dd
        0x3f794ff5
        0x3f796cae
        0x3f798909
        0x3f79a507
        0x3f79c0a9
        0x3f79dbee
        0x3f79f6d9
        0x3f7a1169
        0x3f7a2ba0
        0x3f7a457e
        0x3f7a5f04
        0x3f7a7833
        0x3f7a910b
        0x3f7aa98d
        0x3f7ac1ba
        0x3f7ad992
        0x3f7af117
        0x3f7b0849
        0x3f7b1f28
        0x3f7b35b6
        0x3f7b4bf4
        0x3f7b61e1
        0x3f7b777e
        0x3f7b8cce
        0x3f7ba1cf
        0x3f7bb683
        0x3f7bcaeb
        0x3f7bdf07
        0x3f7bf2d8
        0x3f7c065f
        0x3f7c199c
        0x3f7c2c90
        0x3f7c3f3d
        0x3f7c51a2
        0x3f7c63c0
        0x3f7c7598
        0x3f7c872b
        0x3f7c987a
        0x3f7ca984
        0x3f7cba4c
        0x3f7ccad0
        0x3f7cdb14
        0x3f7ceb16
        0x3f7cfad8
        0x3f7d0a5a
        0x3f7d199d
        0x3f7d28a2
        0x3f7d3769
        0x3f7d45f4
        0x3f7d5442
        0x3f7d6254
        0x3f7d702c    # 0.98999286f
        0x3f7d7dc9
        0x3f7d8b2d
        0x3f7d9858
        0x3f7da54b
        0x3f7db206
        0x3f7dbe8b
        0x3f7dcad9
        0x3f7dd6f1
        0x3f7de2d5
        0x3f7dee84
        0x3f7df9ff
        0x3f7e0548
        0x3f7e105e
        0x3f7e1b42
        0x3f7e25f5
        0x3f7e3078
        0x3f7e3aca
        0x3f7e44ee
        0x3f7e4ee2
        0x3f7e58a9
        0x3f7e6242
        0x3f7e6bae
        0x3f7e74ee
        0x3f7e7e03
        0x3f7e86ec
        0x3f7e8faa
        0x3f7e983f
        0x3f7ea0aa
        0x3f7ea8ed
        0x3f7eb107
        0x3f7eb8fa
        0x3f7ec0c5
        0x3f7ec86a
        0x3f7ecfe9
        0x3f7ed743
        0x3f7ede77
        0x3f7ee588
        0x3f7eec74
        0x3f7ef33d
        0x3f7ef9e3    # 0.99600047f
        0x3f7f0067
        0x3f7f06ca
        0x3f7f0d0b
        0x3f7f132b    # 0.99638623f
        0x3f7f192b
        0x3f7f1f0b
        0x3f7f24cc
        0x3f7f2a6e
        0x3f7f2ff2
        0x3f7f3559
        0x3f7f3aa2
        0x3f7f3fce
        0x3f7f44dd
        0x3f7f49d1
        0x3f7f4ea9
        0x3f7f5367
        0x3f7f5809
        0x3f7f5c92
        0x3f7f6101
        0x3f7f6556
        0x3f7f6993
        0x3f7f6db8
        0x3f7f71c4
        0x3f7f75b9
        0x3f7f7997
        0x3f7f7d5e
        0x3f7f810e
        0x3f7f84a9
        0x3f7f882e
        0x3f7f8b9e
        0x3f7f8ef9
        0x3f7f9240
        0x3f7f9573
        0x3f7f9892
        0x3f7f9b9e
        0x3f7f9e97
        0x3f7fa17d
        0x3f7fa451
        0x3f7fa713
        0x3f7fa9c4
        0x3f7fac63
        0x3f7faef2
        0x3f7fb170
        0x3f7fb3de
        0x3f7fb63c
        0x3f7fb88a
        0x3f7fbac9
        0x3f7fbcfa
        0x3f7fbf1b
        0x3f7fc12e
        0x3f7fc334
        0x3f7fc52b
        0x3f7fc715
        0x3f7fc8f2
        0x3f7fcac2
        0x3f7fcc85
        0x3f7fce3c
        0x3f7fcfe6
        0x3f7fd185
        0x3f7fd319
        0x3f7fd4a1
        0x3f7fd61e
        0x3f7fd790
        0x3f7fd8f8
        0x3f7fda55
        0x3f7fdba8
        0x3f7fdcf1
        0x3f7fde31
        0x3f7fdf67
        0x3f7fe094
        0x3f7fe1b8
        0x3f7fe2d3
        0x3f7fe3e6
        0x3f7fe4f0
        0x3f7fe5f2
        0x3f7fe6ec
        0x3f7fe7df
        0x3f7fe8c9
        0x3f7fe9ad
        0x3f7fea89
        0x3f7feb5e
        0x3f7fec2d
        0x3f7fecf4
        0x3f7fedb6
        0x3f7fee70
        0x3f7fef25
        0x3f7fefd4
        0x3f7ff07d
        0x3f7ff120
        0x3f7ff1bd
        0x3f7ff256
        0x3f7ff2e9
        0x3f7ff377
        0x3f7ff3ff
        0x3f7ff484
        0x3f7ff503
        0x3f7ff57e
        0x3f7ff5f4
        0x3f7ff667
        0x3f7ff6d5
        0x3f7ff73e
        0x3f7ff7a4
        0x3f7ff807
        0x3f7ff865
        0x3f7ff8c0
        0x3f7ff917
        0x3f7ff96c
        0x3f7ff9bc    # 0.9999044f
        0x3f7ffa0a    # 0.99990904f
        0x3f7ffa54    # 0.99991345f
        0x3f7ffa9c    # 0.99991775f
        0x3f7ffae1    # 0.99992186f
        0x3f7ffb22    # 0.99992573f
        0x3f7ffb62    # 0.99992955f
        0x3f7ffb9e    # 0.9999331f
        0x3f7ffbd8    # 0.9999366f
        0x3f7ffc10    # 0.9999399f
        0x3f7ffc45    # 0.9999431f
        0x3f7ffc78    # 0.9999461f
        0x3f7ffca9    # 0.99994904f
        0x3f7ffcd7    # 0.9999518f
        0x3f7ffd04    # 0.99995446f
        0x3f7ffd2e    # 0.99995697f
        0x3f7ffd57    # 0.9999594f
        0x3f7ffd7e    # 0.99996173f
        0x3f7ffda3    # 0.99996394f
        0x3f7ffdc6    # 0.999966f
        0x3f7ffde8    # 0.99996805f
        0x3f7ffe08    # 0.99996996f
        0x3f7ffe26    # 0.99997175f
        0x3f7ffe43    # 0.9999735f
        0x3f7ffe5f    # 0.99997514f
        0x3f7ffe79    # 0.9999767f
        0x3f7ffe92
        0x3f7ffeaa    # 0.9999796f
        0x3f7ffec0    # 0.9999809f
        0x3f7ffed5    # 0.9999822f
        0x3f7ffeea    # 0.99998343f
        0x3f7ffefd    # 0.99998456f
        0x3f7fff0f    # 0.99998564f
        0x3f7fff20    # 0.99998665f
        0x3f7fff30    # 0.9999876f
        0x3f7fff3f    # 0.9999885f
        0x3f7fff4e    # 0.9999894f
        0x3f7fff5b    # 0.99999017f
        0x3f7fff68    # 0.99999094f
        0x3f7fff74    # 0.99999166f
        0x3f7fff7f
        0x3f7fff8a    # 0.99999297f
        0x3f7fff94    # 0.99999356f
        0x3f7fff9d    # 0.9999941f
        0x3f7fffa5    # 0.9999946f
        0x3f7fffae    # 0.9999951f
        0x3f7fffb5    # 0.9999955f
        0x3f7fffbc    # 0.99999595f
        0x3f7fffc3    # 0.99999636f
        0x3f7fffc9    # 0.9999967f
        0x3f7fffce    # 0.999997f
        0x3f7fffd4    # 0.9999974f
        0x3f7fffd9    # 0.9999977f
        0x3f7fffdd    # 0.9999979f
        0x3f7fffe1    # 0.99999815f
        0x3f7fffe5    # 0.9999984f
        0x3f7fffe8    # 0.99999857f
        0x3f7fffec    # 0.9999988f
        0x3f7fffee    # 0.9999989f
        0x3f7ffff1    # 0.9999991f
        0x3f7ffff3    # 0.9999992f
        0x3f7ffff6    # 0.9999994f
        0x3f7ffff7    # 0.99999946f
        0x3f7ffff9    # 0.9999996f
        0x3f7ffffb    # 0.9999997f
        0x3f7ffffc    # 0.99999976f
        0x3f7ffffd    # 0.9999998f
        0x3f7ffffe    # 0.9999999f
        0x3f7fffff    # 0.99999994f
    .end array-data

    :array_3
    .array-data 4
        0x383db780
        0x3905a5d6
        0x39849d03
        0x39e34945
        0x3a32f7e6
        0x3a8526f8
        0x3abe152f
        0x3b03646a
        0x3b31029f
        0x3b69675e
        0x3b971a67
        0x3bc0960e
        0x3bf21602
        0x3c164bba
        0x3c389214
        0x3c60687c
        0x3c872f05
        0x3ca182c1
        0x3cbf7a1d
        0x3ce1606d
        0x3d03c082
        0x3d19133e
        0x3d30cd00
        0x3d4b113b
        0x3d6801da
        0x3d83df6f
        0x3d9532f3
        0x3da808ed
        0x3dbc6d38
        0x3dd269eb
        0x3dea0727
        0x3e01a576
        0x3e0f1c77
        0x3e1d693a
        0x3e2c8b1b
        0x3e3c8025
        0x3e4d4503
        0x3e5ed4fd
        0x3e7129f5
        0x3e821e33
        0x3e8c01b5
        0x3e963a61
        0x3ea0c26f
        0x3eab9379
        0x3eb6a683
        0x3ec1f406
        0x3ecd73fe
        0x3ed91df8
        0x3ee4e924
        0x3ef0cc60
        0x3efcbe51
        0x3f045aba
        0x3f0a5418
        0x3f104675
        0x3f162d0e
        0x3f1c0335
        0x3f21c458
        0x3f276c0e
        0x3f2cf61d
        0x3f325e89
        0x3f37a194
        0x3f3cbbcb
        0x3f41aa0d
        0x3f46698e
        0x3f4af7dc
        0x3f4f52e6
        0x3f5378fc
        0x3f5768d1
        0x3f5b217d
        0x3f5ea279
        0x3f61eba1
        0x3f64fd31
        0x3f67d7bc
        0x3f6a7c2f
        0x3f6cebc4
        0x3f6f27ff
        0x3f7132a8
        0x3f730dbe
        0x3f74bb76
        0x3f763e2a
        0x3f779858
        0x3f78cc93
        0x3f79dd7e
        0x3f7acdc3
        0x3f7ba00a
        0x3f7c56f3
        0x3f7cf50d
        0x3f7d7cd2
        0x3f7df09f
        0x3f7e52b6
        0x3f7ea531
        0x3f7eea08
        0x3f7f2309
        0x3f7f51dc
        0x3f7f77ff
        0x3f7f96c9
        0x3f7faf69
        0x3f7fc2eb
        0x3f7fd238
        0x3f7fde16
        0x3f7fe731
        0x3f7fee18
        0x3f7ff343
        0x3f7ff714
        0x3f7ff9da    # 0.9999062f
        0x3f7ffbd7    # 0.9999365f
        0x3f7ffd3e    # 0.9999579f
        0x3f7ffe36    # 0.9999727f
        0x3f7ffede    # 0.9999827f
        0x3f7fff4e    # 0.9999894f
        0x3f7fff96    # 0.9999937f
        0x3f7fffc3    # 0.99999636f
        0x3f7fffde    # 0.999998f
        0x3f7fffee    # 0.9999989f
        0x3f7ffff7    # 0.99999946f
        0x3f7ffffc    # 0.99999976f
        0x3f7ffffe    # 0.9999999f
        0x3f7fffff    # 0.99999994f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method
