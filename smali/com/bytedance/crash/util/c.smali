.class public final Lcom/bytedance/crash/util/c;
.super Ljava/lang/Object;
.source "AppExitInfoUtils.java"


# static fields
.field private static final A:I = 0xb

.field private static final B:I = 0xc

.field private static final C:I = 0xd

.field private static final D:I = 0xe

.field private static final E:I = 0xf

.field private static final F:I = 0x10

.field private static final G:I = 0x11

.field private static final H:I = 0x12

.field private static final I:I = 0x13

.field private static final J:I = 0x14

.field private static final K:I = 0x15

.field private static final L:I = 0x16

.field private static final M:I = 0x17

.field private static final N:I = 0x18

.field private static final O:I = 0x19

.field private static P:Ljava/lang/String; = "UNKOWN"

.field private static Q:Ljava/lang/String; = "UNKOWN"

.field private static R:Ljava/lang/String; = "0"

.field private static S:Ljava/lang/String; = "0"

.field private static T:Ljava/lang/String; = null

.field private static U:Ljava/lang/String; = null

.field private static V:Ljava/lang/String; = null

.field private static W:Ljava/lang/String; = null

.field private static X:Ljava/lang/String; = null

.field private static Y:Ljava/lang/String; = null

.field private static Z:Ljava/lang/String; = null

.field private static final a:I = 0x0

.field private static aa:Ljava/lang/String; = null

.field private static ab:Ljava/lang/String; = null

.field private static ac:Ljava/lang/String; = null

.field private static ad:Ljava/lang/String; = null

.field private static ae:Ljava/lang/String; = null

.field private static af:Ljava/lang/String; = null

.field private static ag:Ljava/lang/String; = null

.field private static ah:Ljava/lang/String; = null

.field private static ai:Ljava/lang/String; = null

.field private static aj:Ljava/lang/String; = null

.field private static ak:Ljava/lang/String; = null

.field private static final b:I = 0x1

.field private static final c:I = 0x2

.field private static final d:I = 0x3

.field private static final e:I = 0x4

.field private static final f:I = 0x5

.field private static final g:I = 0x6

.field private static final h:I = 0x7

.field private static final i:I = 0x8

.field private static final j:I = 0x9

.field private static final k:I = 0xa

.field private static final l:I = 0xb

.field private static final m:I = 0xc

.field private static final n:I = 0xd

.field private static final o:I = 0xe

.field private static final p:I = 0x0

.field private static final q:I = 0x1

.field private static final r:I = 0x2

.field private static final s:I = 0x3

.field private static final t:I = 0x4

.field private static final u:I = 0x5

.field private static final v:I = 0x6

.field private static final w:I = 0x7

.field private static final x:I = 0x8

.field private static final y:I = 0x9

.field private static final z:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ExitInfoToProp(Landroid/app/ApplicationExitInfo;Ljava/util/Properties;)V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/c;->a(Ljava/lang/String;)V

    const-string v0, "process"

    sget-object v1, Lcom/bytedance/crash/util/c;->Z:Ljava/lang/String;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "reason"

    sget-object v1, Lcom/bytedance/crash/util/c;->aa:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    :goto_1
    invoke-static {v1}, Lcom/bytedance/crash/util/c;->a(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v1

    goto :goto_1

    :goto_2
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "description"

    sget-object v1, Lcom/bytedance/crash/util/c;->ai:Ljava/lang/String;

    if-eqz v1, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "status"

    sget-object v1, Lcom/bytedance/crash/util/c;->ae:Ljava/lang/String;

    if-eqz v1, :cond_3

    goto :goto_4

    :cond_3
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_4
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "importance"

    sget-object v1, Lcom/bytedance/crash/util/c;->af:Ljava/lang/String;

    if-eqz v1, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_5
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "pss"

    sget-object v1, Lcom/bytedance/crash/util/c;->ag:Ljava/lang/String;

    if-eqz v1, :cond_5

    goto :goto_6

    :cond_5
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    :goto_6
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "rss"

    sget-object v1, Lcom/bytedance/crash/util/c;->ah:Ljava/lang/String;

    if-eqz v1, :cond_6

    goto :goto_7

    :cond_6
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getRss()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    :goto_7
    invoke-virtual {p1, v0, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string p0, "sub_reason"

    sget-object v0, Lcom/bytedance/crash/util/c;->ac:Ljava/lang/String;

    if-eqz v0, :cond_7

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/crash/util/c;->b(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    const-string v0, "UNKNOWN"

    :goto_8
    invoke-virtual {p1, p0, v0}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "KillInfo ExitInfoToProp err: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    :goto_9
    return-void
.end method

.method public static a()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/c;->ab:Ljava/lang/String;

    return-object v0
.end method

.method public static a(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const-string p0, "UNKNOWN"

    return-object p0

    :pswitch_0
    const-string p0, "FREEZER"

    return-object p0

    :pswitch_1
    const-string p0, "OTHER KILLS BY SYSTEM"

    return-object p0

    :pswitch_2
    const-string p0, "DEPENDENCY DIED"

    return-object p0

    :pswitch_3
    const-string p0, "USER STOPPED"

    return-object p0

    :pswitch_4
    const-string p0, "USER REQUESTED"

    return-object p0

    :pswitch_5
    const-string p0, "EXCESSIVE RESOURCE USAGE"

    return-object p0

    :pswitch_6
    const-string p0, "PERMISSION CHANGE"

    return-object p0

    :pswitch_7
    const-string p0, "INITIALIZATION FAILURE"

    return-object p0

    :pswitch_8
    const-string p0, "ANR"

    return-object p0

    :pswitch_9
    const-string p0, "APP CRASH(NATIVE)"

    return-object p0

    :pswitch_a
    const-string p0, "APP CRASH(EXCEPTION)"

    return-object p0

    :pswitch_b
    const-string p0, "LOW_MEMORY"

    return-object p0

    :pswitch_c
    const-string p0, "SIGNALED"

    return-object p0

    :pswitch_d
    const-string p0, "EXIT_SELF"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static a(Ljava/lang/String;)V
    .locals 2

    const-string v0, "KillInfo: mTimestamp:"

    :try_start_0
    const-string v1, "timestamp=(.*?) pid=(.*?) realUid=(.*?) packageUid=(.*?) definingUid=(.*?) user=(.*?) process=(.*?) reason=(.*?) \\((.*?)\\) subreason=(.*?) \\((.*?)\\) status=(.*?) importance=(.*?) pss=(.*?) rss=(.*?) description=(.*?) state=(.*?) trace=(.*)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->T:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->U:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->V:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->W:Ljava/lang/String;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->X:Ljava/lang/String;

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->Y:Ljava/lang/String;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->Z:Ljava/lang/String;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->aa:Ljava/lang/String;

    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ab:Ljava/lang/String;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ac:Ljava/lang/String;

    const/16 v1, 0xb

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ad:Ljava/lang/String;

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ae:Ljava/lang/String;

    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->af:Ljava/lang/String;

    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ag:Ljava/lang/String;

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ah:Ljava/lang/String;

    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->ai:Ljava/lang/String;

    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/crash/util/c;->aj:Ljava/lang/String;

    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->ak:Ljava/lang/String;

    sget-object p0, Lcom/bytedance/crash/util/c;->ab:Ljava/lang/String;

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/crash/util/c;->T:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mPid:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->U:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mProcess:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->Z:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mReason:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ab:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mSubreason:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ad:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mDescription:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ai:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mStatus:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ae:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mImportance:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->af:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mPss:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ag:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mRss:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ah:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mRealUid:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->V:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mPackageUid:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->W:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mDefiningUid:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->X:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mUser:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->Y:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mState:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->aj:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mTrace:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/bytedance/crash/util/c;->ak:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KillInfo err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public static b()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/c;->ad:Ljava/lang/String;

    return-object v0
.end method

.method public static b(I)Ljava/lang/String;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const-string p0, "UNKNOWN"

    return-object p0

    :pswitch_0
    const-string p0, "PACKAGE UPDATE"

    return-object p0

    :pswitch_1
    const-string p0, "KILL BACKGROUND"

    return-object p0

    :pswitch_2
    const-string p0, "STOP APP"

    return-object p0

    :pswitch_3
    const-string p0, "REMOVE TASK"

    return-object p0

    :pswitch_4
    const-string p0, "FORCE STOP"

    return-object p0

    :pswitch_5
    const-string p0, "FREEZER BINDER TRANSACTION"

    return-object p0

    :pswitch_6
    const-string p0, "FREEZER BINDER IOCTL"

    return-object p0

    :pswitch_7
    const-string p0, "CACHED IDLE FORCED APP STANDBY"

    return-object p0

    :pswitch_8
    const-string p0, "ISOLATED NOT NEEDED"

    return-object p0

    :pswitch_9
    const-string p0, "REMOVE LRU"

    return-object p0

    :pswitch_a
    const-string p0, "IMPERCEPTIBLE"

    return-object p0

    :pswitch_b
    const-string p0, "INVALID STATE"

    return-object p0

    :pswitch_c
    const-string p0, "INVALID START"

    return-object p0

    :pswitch_d
    const-string p0, "KILL PID"

    return-object p0

    :pswitch_e
    const-string p0, "KILL UID"

    return-object p0

    :pswitch_f
    const-string p0, "KILL ALL BG EXCEPT"

    return-object p0

    :pswitch_10
    const-string p0, "KILL ALL FG"

    return-object p0

    :pswitch_11
    const-string p0, "SYSTEM UPDATE_DONE"

    return-object p0

    :pswitch_12
    const-string p0, "EXCESSIVE CPU USAGE"

    return-object p0

    :pswitch_13
    const-string p0, "MEMORY PRESSURE"

    return-object p0

    :pswitch_14
    const-string p0, "LARGE CACHED"

    return-object p0

    :pswitch_15
    const-string p0, "TRIM EMPTY"

    return-object p0

    :pswitch_16
    const-string p0, "TOO MANY EMPTY PROCS"

    return-object p0

    :pswitch_17
    const-string p0, "TOO MANY CACHED PROCS"

    return-object p0

    :pswitch_18
    const-string p0, "WAIT FOR DEBUGGER"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    if-eqz p0, :cond_14

    :try_start_0
    const-string v0, "0.00"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v0, "MB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v4, v0, v2

    if-ltz v4, :cond_13

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1e

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    const-string p0, "[1~30MB]"

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x3c

    cmp-long v6, v0, v2

    if-lez v6, :cond_2

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_2

    const-string p0, "(30~100MB]"

    goto/16 :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x64

    cmp-long v6, v0, v4

    if-lez v6, :cond_3

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_3

    const-string p0, "(60~100MB]"

    goto/16 :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0xc8

    cmp-long v6, v0, v2

    if-lez v6, :cond_4

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_4

    const-string p0, "(100~150MB]"

    goto/16 :goto_1

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x12c

    cmp-long v6, v0, v4

    if-lez v6, :cond_5

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_5

    const-string p0, "(200~300MB]"

    goto/16 :goto_1

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x190

    cmp-long v6, v0, v2

    if-lez v6, :cond_6

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_6

    const-string p0, "(300~400MB]"

    goto/16 :goto_1

    :cond_6
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1f4

    cmp-long v6, v0, v4

    if-lez v6, :cond_7

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_7

    const-string p0, "(400~500MB]"

    goto/16 :goto_1

    :cond_7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x258

    cmp-long v6, v0, v2

    if-lez v6, :cond_8

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_8

    const-string p0, "(500~600MB]"

    goto/16 :goto_1

    :cond_8
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x2bc

    cmp-long v6, v0, v4

    if-lez v6, :cond_9

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_9

    const-string p0, "(600~700MB]"

    goto/16 :goto_1

    :cond_9
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x320

    cmp-long v6, v0, v2

    if-lez v6, :cond_a

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_a

    const-string p0, "(700~800MB]"

    goto/16 :goto_1

    :cond_a
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x384

    cmp-long v6, v0, v4

    if-lez v6, :cond_b

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_b

    const-string p0, "(800~900MB]"

    goto/16 :goto_1

    :cond_b
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    cmp-long v6, v0, v2

    if-lez v6, :cond_c

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_c

    const-string p0, "(900~1000MB]"

    goto/16 :goto_1

    :cond_c
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x5dc

    cmp-long v6, v0, v4

    if-lez v6, :cond_d

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_d

    const-string p0, "(1GB~1.5GB]"

    goto/16 :goto_1

    :cond_d
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x7d0

    cmp-long v6, v0, v2

    if-lez v6, :cond_e

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_e

    const-string p0, "(1.5GB~2GB]"

    goto :goto_1

    :cond_e
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    cmp-long v6, v0, v4

    if-lez v6, :cond_f

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    const-string p0, "(2GB~3GB]"

    goto :goto_1

    :cond_f
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0xfa0

    cmp-long v6, v0, v2

    if-lez v6, :cond_10

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_10

    const-string p0, "(3GB~4GB]"

    goto :goto_1

    :cond_10
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1770

    cmp-long v6, v0, v4

    if-lez v6, :cond_11

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_11

    const-string p0, "(4GB~6GB]"

    goto :goto_1

    :cond_11
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-lez v4, :cond_12

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1f40

    cmp-long p0, v0, v2

    if-gtz p0, :cond_12

    const-string p0, "(6GB~8GB]"

    goto :goto_1

    :cond_12
    const-string p0, ">8G"

    goto :goto_1

    :cond_13
    const-string p0, "< 1MB"

    goto :goto_1

    :cond_14
    :goto_0
    const-string p0, "not obtained"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-string p0, "invalid"

    :goto_1
    return-object p0
.end method

.method public static enableProcessExitReason()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static filterExitReason(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "filters"

    const-string v1, "not obtained"

    const-string v2, "KillInfo prop.load err: "

    :try_start_0
    const-string v3, "has_exit_info"

    const-string v4, "true"

    invoke-static {p1, v0, v3, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v3, Ljava/util/Properties;

    invoke-direct {v3}, Ljava/util/Properties;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v4, Ljava/io/StringReader;

    invoke-direct {v4, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/Properties;->load(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    :goto_0
    const-string p0, "reason"

    invoke-virtual {v3, p0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->P:Ljava/lang/String;

    const-string p0, "sub_reason"

    invoke-virtual {v3, p0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->Q:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/bytedance/crash/util/c;->b(I)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->Q:Ljava/lang/String;

    const-string p0, "pss"

    invoke-virtual {v3, p0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->ag:Ljava/lang/String;

    const-string p0, "rss"

    invoke-virtual {v3, p0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->ah:Ljava/lang/String;

    sget-object p0, Lcom/bytedance/crash/util/c;->ag:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/crash/util/c;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->R:Ljava/lang/String;

    sget-object p0, Lcom/bytedance/crash/util/c;->ah:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/crash/util/c;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/util/c;->S:Ljava/lang/String;

    const-string p0, "exit_reason"

    sget-object v2, Lcom/bytedance/crash/util/c;->ab:Ljava/lang/String;

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    move-object v2, v1

    :goto_1
    invoke-static {p1, v0, p0, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "exit_sub_reason"

    sget-object v2, Lcom/bytedance/crash/util/c;->ad:Ljava/lang/String;

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    move-object v2, v1

    :goto_2
    invoke-static {p1, v0, p0, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "exit_status"

    const-string v2, "status"

    invoke-virtual {v3, v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, p0, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "exit_pss"

    sget-object v2, Lcom/bytedance/crash/util/c;->R:Ljava/lang/String;

    if-eqz v2, :cond_2

    goto :goto_3

    :cond_2
    move-object v2, v1

    :goto_3
    invoke-static {p1, v0, p0, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "exit_rss"

    sget-object v2, Lcom/bytedance/crash/util/c;->S:Ljava/lang/String;

    if-eqz v2, :cond_3

    move-object v1, v2

    :cond_3
    invoke-static {p1, v0, p0, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "KillInfo filterExitReason err"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    :goto_4
    return-void
.end method

.method public static getProcessExitReasons()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/ApplicationExitInfo;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/util/c;->enableProcessExitReason()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    const-string v2, "activity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    if-nez v2, :cond_2

    return-object v1

    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    const/16 v4, 0x1e

    invoke-virtual {v2, v0, v3, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_3

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    :goto_0
    return-object v1
.end method
