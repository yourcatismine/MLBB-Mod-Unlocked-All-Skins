.class public Lcom/moba/unityplugin/ActivityInstanceManager;
.super Ljava/lang/Object;
.source "ActivityInstanceManager.java"


# static fields
.field private static mCurrentActivity:Landroid/app/Activity;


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

.method public static GetCurrentActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/ActivityInstanceManager;->mCurrentActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public static SetupEnvironment(Landroid/app/Activity;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/ActivityInstanceManager;->mCurrentActivity:Landroid/app/Activity;

    return-void
.end method
