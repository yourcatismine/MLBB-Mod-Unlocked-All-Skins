.class Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;
.super Landroid/telephony/PhoneStateListener;
.source "AndroidCellularSignalStrength.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CellStateListener"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    return-void
.end method

.method private constructor <init>(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;->this$0:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;-><init>(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;)V

    return-void
.end method


# virtual methods
.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 2

    const-string v0, "onSignalStrengthsChanged, SignalLevel:"

    :try_start_0
    iget-object v1, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;->this$0:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result p1

    invoke-static {v1, p1}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->access$102(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;I)I

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->access$200()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;->this$0:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    invoke-static {v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->access$100(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget-object p1, p0, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength$CellStateListener;->this$0:Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    const/high16 v0, -0x80000000

    invoke-static {p1, v0}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->access$102(Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;I)I

    :goto_0
    return-void
.end method
