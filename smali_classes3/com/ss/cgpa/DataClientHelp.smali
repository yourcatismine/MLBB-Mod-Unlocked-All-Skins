.class public Lcom/ss/cgpa/DataClientHelp;
.super Lcom/ss/cgpa/BaseDataHelp;
.source ""


# instance fields
.field private debugTag:Ljava/lang/String;

.field private digestUtils:Lcom/ss/cgpa/b;

.field private initAesSecretKey:Ljava/lang/String;

.field private initDesSecretKey:Ljava/lang/String;

.field private randomKey:Ljava/lang/String;

.field private randomSession:Ljava/lang/String;

.field private randomStr:Ljava/lang/String;

.field private selfPkgName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Lcom/ss/cgpa/BaseDataHelp;-><init>()V

    const-string v0, "b7e6e4b8e0e5e4e5e8f0f4f4bcf0b8ba"

    invoke-static {v0}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->initAesSecretKey:Ljava/lang/String;

    const-string v0, "efe8bbe8a9e8e9fa"

    invoke-static {v0}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->initDesSecretKey:Ljava/lang/String;

    const-class v0, Lcom/ss/cgpa/DataClientHelp;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->debugTag:Ljava/lang/String;

    iput-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->selfPkgName:Ljava/lang/String;

    new-instance p1, Lcom/ss/cgpa/b;

    invoke-direct {p1}, Lcom/ss/cgpa/b;-><init>()V

    iput-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    iget-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->initDesSecretKey:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ss/cgpa/DataClientHelp;->setDesSecretKey(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->initAesSecretKey:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ss/cgpa/DataClientHelp;->setAesSecretKey(Ljava/lang/String;)V

    const-string/jumbo p1, "s"

    invoke-virtual {p0, p1}, Lcom/ss/cgpa/DataClientHelp;->getRandomSha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->randomStr:Ljava/lang/String;

    const-string v0, "k"

    invoke-virtual {p0, v0}, Lcom/ss/cgpa/DataClientHelp;->getRandomSha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->randomKey:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ss/cgpa/DataClientHelp;->getRandomSha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->randomSession:Ljava/lang/String;

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    invoke-virtual {v0, p1}, Lcom/ss/cgpa/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->randomSession:Ljava/lang/String;

    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {p1, p0}, Lcom/ss/cgpa/NativeDataHelp;->setDataClientHelp(Lcom/ss/cgpa/DataClientHelp;)V

    return-void
.end method

.method private getEncryptRandomKey()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    iget-object v1, p0, Lcom/ss/cgpa/DataClientHelp;->randomKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ss/cgpa/b;->h([B)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getEncryptRandomStr()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    iget-object v1, p0, Lcom/ss/cgpa/DataClientHelp;->randomStr:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    sget-object v2, Lcom/ss/cgpa/b$c;->a:Lcom/ss/cgpa/b$c;

    iget-object v3, p0, Lcom/ss/cgpa/DataClientHelp;->randomKey:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/ss/cgpa/b;->a([BLcom/ss/cgpa/b$c;[B)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getRandomKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->randomKey:Ljava/lang/String;

    return-object v0
.end method

.method private getRandomSession()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->randomSession:Ljava/lang/String;

    return-object v0
.end method

.method private getRandomStr()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->randomStr:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public decryptMsg([B)[B
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    invoke-virtual {v0, p1}, Lcom/ss/cgpa/b;->b([B)[B

    move-result-object p1

    return-object p1
.end method

.method public encryptMsg([B)[B
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    invoke-virtual {v0, p1}, Lcom/ss/cgpa/b;->g([B)[B

    move-result-object p1

    return-object p1
.end method

.method protected getRandomSha256(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ss/cgpa/b;->f([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSelfPkgName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->selfPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public setAesSecretKey(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    sget-object v1, Lcom/ss/cgpa/b$c;->a:Lcom/ss/cgpa/b$c;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/ss/cgpa/b;->b(Lcom/ss/cgpa/b$c;[B)V

    return-void
.end method

.method protected setDebugTag(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/ss/cgpa/BaseDataHelp;->setDebugTag(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ss/cgpa/DataClientHelp;->debugTag:Ljava/lang/String;

    return-void
.end method

.method public setDesSecretKey(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/ss/cgpa/DataClientHelp;->digestUtils:Lcom/ss/cgpa/b;

    sget-object v1, Lcom/ss/cgpa/b$d;->a:Lcom/ss/cgpa/b$d;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/ss/cgpa/b;->b(Lcom/ss/cgpa/b$d;[B)V

    return-void
.end method

.method public updateMsgSecretKey(Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/ss/cgpa/DataClientHelp;->setAesSecretKey(Ljava/lang/String;)V

    return-void
.end method
