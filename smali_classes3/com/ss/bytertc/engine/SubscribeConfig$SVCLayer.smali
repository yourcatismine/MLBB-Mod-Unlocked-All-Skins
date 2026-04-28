.class public final enum Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;
.super Ljava/lang/Enum;
.source "SubscribeConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/SubscribeConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SVCLayer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

.field public static final enum SVCLayerBase:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

.field public static final enum SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

.field public static final enum SVCLayerHigh:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

.field public static final enum SVCLayerMain:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    const-string v1, "SVCLayerDefault"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerDefault:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    new-instance v1, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    const-string v3, "SVCLayerBase"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerBase:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    new-instance v3, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    const-string v5, "SVCLayerMain"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerMain:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    new-instance v5, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    const-string v7, "SVCLayerHigh"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->SVCLayerHigh:Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->$VALUES:[Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->value:I

    return-void
.end method

.method public static convertFromInt(I)Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;
    .locals 1

    invoke-static {}, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->values()[Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->$VALUES:[Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/SubscribeConfig$SVCLayer;->value:I

    return v0
.end method
