.class public Lcom/android/support/AutoOffSystem;
.super Ljava/lang/Object;
.source "AutoOffSystem.java"


# instance fields
.field private systemOn:Z

.field private trustedCertificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 6

    .prologue
    .line 10
    move-object v0, p0

    move-object v2, v0

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 11
    move-object v2, v0

    new-instance v3, Ljava/util/ArrayList;

    move-object v5, v3

    move-object v3, v5

    move-object v4, v5

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/android/support/AutoOffSystem;->trustedCertificates:Ljava/util/List;

    .line 12
    move-object v2, v0

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/support/AutoOffSystem;->systemOn:Z

    return-void
.end method

.method private checkCertificates()Z
    .locals 8

    .prologue
    .line 44
    move-object v0, p0

    move-object v6, v0

    iget-object v6, v6, Lcom/android/support/AutoOffSystem;->trustedCertificates:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v2, v6

    .line 46
    :cond_0
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 49
    const/4 v6, 0x0

    move v0, v6

    :goto_0
    return v0

    .line 44
    :cond_1
    move-object v6, v2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move-object v4, v6

    .line 45
    move-object v6, v0

    move-object v7, v4

    invoke-direct {v6, v7}, Lcom/android/support/AutoOffSystem;->isTrustedCertificate(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 46
    const/4 v6, 0x1

    move v0, v6

    goto :goto_0
.end method

.method private isTrustedCertificate(Ljava/lang/String;)Z
    .locals 5

    .prologue
    .line 53
    move-object v0, p0

    move-object v1, p1

    move-object v3, v1

    const-string v4, "NameExample"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    move v0, v3

    return v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 57
    move-object v0, p0

    new-instance v4, Lcom/android/support/AutoOffSystem;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Lcom/android/support/AutoOffSystem;-><init>()V

    move-object v2, v4

    .line 59
    move-object v4, v2

    const-string v5, "Certigna"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 60
    move-object v4, v2

    const-string v5, "DigiCert Inc"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 61
    move-object v4, v2

    const-string v5, "DigiCert High Assurance EV Root CA"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 62
    move-object v4, v2

    const-string v5, "Digecert Global Root G3"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 63
    move-object v4, v2

    const-string v5, "Digecert Global Root G2"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 64
    move-object v4, v2

    const-string v5, "Digecert Global Root CA"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 65
    move-object v4, v2

    const-string v5, "DigiCert Assured ID Root CA"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 66
    move-object v4, v2

    const-string v5, "DigiCert Assured ID Root G2"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 67
    move-object v4, v2

    const-string v5, "DigiCert Assured ID Root G3"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 68
    move-object v4, v2

    const-string v5, "Chambers of Commerce Root-2008"

    invoke-virtual {v4, v5}, Lcom/android/support/AutoOffSystem;->addTrustedCertificate(Ljava/lang/String;)V

    .line 70
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 71
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 72
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 73
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 74
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 75
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 76
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 77
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 78
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    .line 79
    move-object v4, v2

    invoke-virtual {v4}, Lcom/android/support/AutoOffSystem;->toggleSystem()V

    return-void
.end method


# virtual methods
.method public addTrustedCertificate(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 16
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/AutoOffSystem;->trustedCertificates:Ljava/util/List;

    move-object v4, v1

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v3

    return-void
.end method

.method public removeTrustedCertificate(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 20
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    iget-object v3, v3, Lcom/android/support/AutoOffSystem;->trustedCertificates:Ljava/util/List;

    move-object v4, v1

    invoke-interface {v3, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v3

    return-void
.end method

.method public toggleSystem()V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 24
    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/AutoOffSystem;->trustedCertificates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 25
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "No trusted certificates. System cannot be turned on."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 38
    :goto_0
    return-void

    .line 29
    :cond_0
    move-object v2, v0

    iget-boolean v2, v2, Lcom/android/support/AutoOffSystem;->systemOn:Z

    if-eqz v2, :cond_1

    .line 30
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "Turning system off..."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 31
    move-object v2, v0

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/android/support/AutoOffSystem;->systemOn:Z

    .line 38
    :goto_1
    goto :goto_0

    .line 33
    :cond_1
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "Checking trusted certificates..."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 34
    move-object v2, v0

    invoke-direct {v2}, Lcom/android/support/AutoOffSystem;->checkCertificates()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 35
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "Trusted certificates found. Turning system on."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 36
    move-object v2, v0

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/android/support/AutoOffSystem;->systemOn:Z

    goto :goto_1

    .line 38
    :cond_2
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "No trusted certificates found. System cannot be turned on."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1
.end method
