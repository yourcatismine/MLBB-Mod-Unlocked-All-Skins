.class Lcom/ss/android/agilelogger/a$a;
.super Ljava/lang/Object;
.source "ALog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/agilelogger/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:Ljava/lang/Object;

.field private static b:Lcom/ss/android/agilelogger/a$a; = null

.field private static c:I = 0x0

.field private static final d:I = 0x32


# instance fields
.field public formatType:Lcom/ss/android/agilelogger/utils/b$a;

.field public infoObject:Ljava/lang/Object;

.field public level:I

.field public msg:Ljava/lang/String;

.field public next:Lcom/ss/android/agilelogger/a$a;

.field public tag:Ljava/lang/String;

.field public throwable:Ljava/lang/Throwable;

.field public tid:J

.field public timestampMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ss/android/agilelogger/a$a;->a:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    return-void
.end method

.method public static obtain()Lcom/ss/android/agilelogger/a$a;
    .locals 3

    sget-object v0, Lcom/ss/android/agilelogger/a$a;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/agilelogger/a$a;->b:Lcom/ss/android/agilelogger/a$a;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/ss/android/agilelogger/a$a;->next:Lcom/ss/android/agilelogger/a$a;

    sput-object v2, Lcom/ss/android/agilelogger/a$a;->b:Lcom/ss/android/agilelogger/a$a;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/ss/android/agilelogger/a$a;->next:Lcom/ss/android/agilelogger/a$a;

    sget v2, Lcom/ss/android/agilelogger/a$a;->c:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lcom/ss/android/agilelogger/a$a;->c:I

    monitor-exit v0

    return-object v1

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Lcom/ss/android/agilelogger/a$a;

    invoke-direct {v0}, Lcom/ss/android/agilelogger/a$a;-><init>()V

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public recycle()V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->tag:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->msg:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->throwable:Ljava/lang/Throwable;

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->formatType:Lcom/ss/android/agilelogger/utils/b$a;

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->infoObject:Ljava/lang/Object;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/ss/android/agilelogger/a$a;->tid:J

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ss/android/agilelogger/a$a;->timestampMs:J

    iput-object v0, p0, Lcom/ss/android/agilelogger/a$a;->next:Lcom/ss/android/agilelogger/a$a;

    sget-object v0, Lcom/ss/android/agilelogger/a$a;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/ss/android/agilelogger/a$a;->c:I

    const/16 v2, 0x32

    if-ge v1, v2, :cond_0

    sget-object v2, Lcom/ss/android/agilelogger/a$a;->b:Lcom/ss/android/agilelogger/a$a;

    iput-object v2, p0, Lcom/ss/android/agilelogger/a$a;->next:Lcom/ss/android/agilelogger/a$a;

    sput-object p0, Lcom/ss/android/agilelogger/a$a;->b:Lcom/ss/android/agilelogger/a$a;

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/ss/android/agilelogger/a$a;->c:I

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
