.class Lcom/netease/nis/captcha/c$b;
.super Ljava/lang/Object;
.source "CaptchaTipDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/netease/nis/captcha/c;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/netease/nis/captcha/c;


# direct methods
.method constructor <init>(Lcom/netease/nis/captcha/c;)V
    .locals 0

    iput-object p1, p0, Lcom/netease/nis/captcha/c$b;->a:Lcom/netease/nis/captcha/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/netease/nis/captcha/c$b;->a:Lcom/netease/nis/captcha/c;

    invoke-virtual {p1}, Lcom/netease/nis/captcha/c;->dismiss()V

    return-void
.end method
