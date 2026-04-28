.class Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;
.super Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;
.source "FakeDanmakuView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->parse()Lmaster/flame/danmaku/danmaku/model/IDanmakus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer<",
        "Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

.field private final synthetic val$danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;


# direct methods
.method constructor <init>(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;Lmaster/flame/danmaku/danmaku/model/IDanmakus;)V
    .locals 0

    iput-object p1, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    iput-object p2, p0, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->val$danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-direct {p0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus$Consumer;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    invoke-virtual {p0, p1}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->accept(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)I

    move-result p1

    return p1
.end method

.method public accept(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)I
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getTime()J

    move-result-wide v2

    iget-object v4, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v4}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$0(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)J

    move-result-wide v4

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-gez v7, :cond_0

    return v6

    :cond_0
    iget-object v4, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v4}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$1(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)J

    move-result-wide v4

    cmp-long v7, v2, v4

    if-lez v7, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    iget-object v2, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v2}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$2(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v2

    iget-object v2, v2, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    invoke-virtual/range {p1 .. p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getType()I

    move-result v3

    iget-object v4, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v4}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$2(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->createDanmaku(ILmaster/flame/danmaku/danmaku/model/android/DanmakuContext;)Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual/range {p1 .. p1}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTime(J)V

    iget-object v3, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->text:Ljava/lang/CharSequence;

    invoke-static {v2, v3}, Lmaster/flame/danmaku/danmaku/util/DanmakuUtils;->fillText(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;Ljava/lang/CharSequence;)V

    iget v3, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textSize:F

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textSize:F

    iget v3, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textColor:I

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textColor:I

    iget v3, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textShadowColor:I

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->textShadowColor:I

    instance-of v3, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    if-eqz v3, :cond_2

    move-object v3, v0

    check-cast v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    iget v0, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->index:I

    iput v0, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->index:I

    new-instance v0, Lmaster/flame/danmaku/danmaku/model/Duration;

    invoke-virtual {v3}, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->getDuration()J

    move-result-wide v4

    invoke-direct {v0, v4, v5}, Lmaster/flame/danmaku/danmaku/model/Duration;-><init>(J)V

    iput-object v0, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->duration:Lmaster/flame/danmaku/danmaku/model/Duration;

    iget v0, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->rotateZ:F

    iput v0, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->rotationZ:F

    iget v0, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->rotationY:F

    iput v0, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->rotationY:F

    move-object v0, v2

    check-cast v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;

    iget-boolean v4, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->isQuadraticEaseOut:Z

    iput-boolean v4, v0, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->isQuadraticEaseOut:Z

    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$2(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v0

    iget-object v7, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget v9, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginX:F

    iget v10, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginY:F

    iget v11, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endX:F

    iget v12, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endY:F

    iget-wide v13, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationDuration:J

    iget-wide v4, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->translationStartDelay:J

    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$3(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)F

    move-result v17

    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$4(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)F

    move-result v18

    move-object v8, v2

    move-wide v15, v4

    invoke-virtual/range {v7 .. v18}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->fillTranslationData(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;FFFFJJFF)V

    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$2(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v0

    iget-object v7, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mDanmakuFactory:Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;

    iget v9, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->beginAlpha:I

    iget v10, v3, Lmaster/flame/danmaku/danmaku/model/SpecialDanmaku;->endAlpha:I

    invoke-virtual {v2}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->getDuration()J

    move-result-wide v11

    invoke-virtual/range {v7 .. v12}, Lmaster/flame/danmaku/danmaku/model/android/DanmakuFactory;->fillAlphaData(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;IIJ)V

    return v6

    :cond_2
    iget-object v3, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v3}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$5(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->setTimer(Lmaster/flame/danmaku/danmaku/model/DanmakuTimer;)V

    iget v3, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->mFilterParam:I

    iput v3, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->mFilterParam:I

    iget v0, v0, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->filterResetFlag:I

    iput v0, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->filterResetFlag:I

    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->this$1:Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;

    invoke-static {v0}, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;->access$2(Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser;)Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;

    move-result-object v0

    iget-object v0, v0, Lmaster/flame/danmaku/danmaku/model/android/DanmakuContext;->mGlobalFlagValues:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    iput-object v0, v2, Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;->flags:Lmaster/flame/danmaku/danmaku/model/GlobalFlagValues;

    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->val$danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v0}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->obtainSynchronizer()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    :try_start_0
    iget-object v0, v1, Lmaster/flame/danmaku/ui/widget/FakeDanmakuView$CustomParser$1;->val$danmakus:Lmaster/flame/danmaku/danmaku/model/IDanmakus;

    invoke-interface {v0, v2}, Lmaster/flame/danmaku/danmaku/model/IDanmakus;->addItem(Lmaster/flame/danmaku/danmaku/model/BaseDanmaku;)Z

    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_3
    :goto_0
    return v6
.end method
