.class public Lcom/moba/unityplugin/report/client_report_init;
.super Ljava/lang/Object;
.source "client_report_init.java"


# static fields
.field private static mStartupTime:J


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

.method public static GetStartupTime()J
    .locals 2

    sget-wide v0, Lcom/moba/unityplugin/report/client_report_init;->mStartupTime:J

    return-wide v0
.end method

.method public static SetStartupTime(J)V
    .locals 0

    sput-wide p0, Lcom/moba/unityplugin/report/client_report_init;->mStartupTime:J

    return-void
.end method
