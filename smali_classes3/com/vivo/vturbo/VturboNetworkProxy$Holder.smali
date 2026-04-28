.class final Lcom/vivo/vturbo/VturboNetworkProxy$Holder;
.super Ljava/lang/Object;
.source "VturboNetworkProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/vivo/vturbo/VturboNetworkProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Holder"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/vivo/vturbo/VturboNetworkProxy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/vivo/vturbo/VturboNetworkProxy;

    invoke-direct {v0}, Lcom/vivo/vturbo/VturboNetworkProxy;-><init>()V

    sput-object v0, Lcom/vivo/vturbo/VturboNetworkProxy$Holder;->INSTANCE:Lcom/vivo/vturbo/VturboNetworkProxy;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/vivo/vturbo/VturboNetworkProxy;
    .locals 1

    sget-object v0, Lcom/vivo/vturbo/VturboNetworkProxy$Holder;->INSTANCE:Lcom/vivo/vturbo/VturboNetworkProxy;

    return-object v0
.end method
