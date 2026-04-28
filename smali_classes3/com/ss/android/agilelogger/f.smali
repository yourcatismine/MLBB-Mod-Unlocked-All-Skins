.class public Lcom/ss/android/agilelogger/f;
.super Ljava/lang/Object;
.source "LogItem.java"


# instance fields
.field public className:Ljava/lang/String;

.field public lineNum:Ljava/lang/String;

.field public mFormatType:Lcom/ss/android/agilelogger/utils/b$a;

.field public mLevel:I

.field public mMainThread:Z

.field public mMsg:Ljava/lang/String;

.field public mObj:Ljava/lang/Object;

.field public mObj2:Ljava/lang/Object;

.field public mStackTraceInfo:Ljava/lang/String;

.field public mTag:Ljava/lang/String;

.field public mThreadId:J

.field public mThreadInfo:Ljava/lang/String;

.field public methodName:Ljava/lang/String;

.field public oprationType:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/ss/android/agilelogger/f;->oprationType:I

    return-void
.end method

.method public static obtain()Lcom/ss/android/agilelogger/f;
    .locals 1

    new-instance v0, Lcom/ss/android/agilelogger/f;

    invoke-direct {v0}, Lcom/ss/android/agilelogger/f;-><init>()V

    return-object v0
.end method

.method public static obtain(ILjava/lang/String;Ljava/lang/String;JZ)Lcom/ss/android/agilelogger/f;
    .locals 1

    invoke-static {}, Lcom/ss/android/agilelogger/f;->obtain()Lcom/ss/android/agilelogger/f;

    move-result-object v0

    iput p0, v0, Lcom/ss/android/agilelogger/f;->mLevel:I

    iput-object p1, v0, Lcom/ss/android/agilelogger/f;->mTag:Ljava/lang/String;

    iput-object p2, v0, Lcom/ss/android/agilelogger/f;->mMsg:Ljava/lang/String;

    iput-wide p3, v0, Lcom/ss/android/agilelogger/f;->mThreadId:J

    iput-boolean p5, v0, Lcom/ss/android/agilelogger/f;->mMainThread:Z

    return-object v0
.end method

.method public static obtain(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/ss/android/agilelogger/f;
    .locals 1

    invoke-static {}, Lcom/ss/android/agilelogger/f;->obtain()Lcom/ss/android/agilelogger/f;

    move-result-object v0

    iput p0, v0, Lcom/ss/android/agilelogger/f;->mLevel:I

    iput-object p1, v0, Lcom/ss/android/agilelogger/f;->mTag:Ljava/lang/String;

    iput-object p2, v0, Lcom/ss/android/agilelogger/f;->mMsg:Ljava/lang/String;

    iput-object p3, v0, Lcom/ss/android/agilelogger/f;->mThreadInfo:Ljava/lang/String;

    iput-object p4, v0, Lcom/ss/android/agilelogger/f;->mStackTraceInfo:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public recycle()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method
