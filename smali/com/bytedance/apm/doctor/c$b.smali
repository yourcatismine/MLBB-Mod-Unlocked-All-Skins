.class Lcom/bytedance/apm/doctor/c$b;
.super Ljava/lang/Object;
.source "DoctorManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/doctor/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# static fields
.field private static final a:Lcom/bytedance/apm/doctor/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/doctor/c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/doctor/c;-><init>(Lcom/bytedance/apm/doctor/c$1;)V

    sput-object v0, Lcom/bytedance/apm/doctor/c$b;->a:Lcom/bytedance/apm/doctor/c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/apm/doctor/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/doctor/c$b;->a:Lcom/bytedance/apm/doctor/c;

    return-object v0
.end method
