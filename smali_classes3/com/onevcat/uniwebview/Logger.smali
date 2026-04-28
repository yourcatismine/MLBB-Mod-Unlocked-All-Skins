.class Lcom/onevcat/uniwebview/Logger;
.super Ljava/lang/Object;
.source "Logger.java"


# static fields
.field static final CRITICAL:I = 0x50

.field static final DEBUG:I = 0xa

.field static final INFO:I = 0x14

.field static final OFF:I = 0x63

.field static final VERBOSE:I

.field private static instance:Lcom/onevcat/uniwebview/Logger;


# instance fields
.field private level:I

.field private tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/onevcat/uniwebview/Logger;->tag:Ljava/lang/String;

    iput p2, p0, Lcom/onevcat/uniwebview/Logger;->level:I

    return-void
.end method

.method static getInstance()Lcom/onevcat/uniwebview/Logger;
    .locals 3

    sget-object v0, Lcom/onevcat/uniwebview/Logger;->instance:Lcom/onevcat/uniwebview/Logger;

    if-nez v0, :cond_0

    new-instance v0, Lcom/onevcat/uniwebview/Logger;

    const-string v1, "UniWebView"

    const/16 v2, 0x50

    invoke-direct {v0, v1, v2}, Lcom/onevcat/uniwebview/Logger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/onevcat/uniwebview/Logger;->instance:Lcom/onevcat/uniwebview/Logger;

    :cond_0
    sget-object v0, Lcom/onevcat/uniwebview/Logger;->instance:Lcom/onevcat/uniwebview/Logger;

    return-object v0
.end method

.method private log(ILjava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/onevcat/uniwebview/Logger;->getLevel()I

    move-result v0

    if-lt p1, v0, :cond_2

    const/16 v0, 0x50

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lcom/onevcat/uniwebview/Logger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/onevcat/uniwebview/Logger;->tag:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method critical(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x50

    invoke-direct {p0, v0, p1}, Lcom/onevcat/uniwebview/Logger;->log(ILjava/lang/String;)V

    return-void
.end method

.method debug(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0xa

    invoke-direct {p0, v0, p1}, Lcom/onevcat/uniwebview/Logger;->log(ILjava/lang/String;)V

    return-void
.end method

.method public getLevel()I
    .locals 1

    iget v0, p0, Lcom/onevcat/uniwebview/Logger;->level:I

    return v0
.end method

.method info(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x14

    invoke-direct {p0, v0, p1}, Lcom/onevcat/uniwebview/Logger;->log(ILjava/lang/String;)V

    return-void
.end method

.method public setLevel(I)V
    .locals 2

    iput p1, p0, Lcom/onevcat/uniwebview/Logger;->level:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Setting logging level to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x63

    invoke-direct {p0, v0, p1}, Lcom/onevcat/uniwebview/Logger;->log(ILjava/lang/String;)V

    return-void
.end method

.method verbose(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/onevcat/uniwebview/Logger;->log(ILjava/lang/String;)V

    return-void
.end method
