.class public Lcom/ss/cgpa/b;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/cgpa/b$d;,
        Lcom/ss/cgpa/b$c;
    }
.end annotation


# static fields
.field private static j:Ljava/lang/String;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljavax/crypto/spec/SecretKeySpec;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljavax/crypto/SecretKey;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/ss/cgpa/b$a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ss/cgpa/b;->j:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "c6ccd8"

    invoke-static {v0}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/b;->a:Ljava/lang/String;

    const-string v0, "c6ccd8a6cacac9a6d7d2d8caaac9fafdf3f0f5fe"

    invoke-static {v0}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/b;->b:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ss/cgpa/b;->c:Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "c3ccd8"

    invoke-static {v1}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/cgpa/b;->d:Ljava/lang/String;

    const-string v1, "c3ccd8a6cacac9a6d7d2d8caaac9fafdf3f0f5fe"

    invoke-static {v1}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/cgpa/b;->e:Ljava/lang/String;

    iput-object v0, p0, Lcom/ss/cgpa/b;->f:Ljavax/crypto/SecretKey;

    const-string v0, "a2b9b3d1"

    invoke-static {v0}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/b;->g:Ljava/lang/String;

    const-string v0, "d4c1caa4bdbcbd"

    invoke-static {v0}, Lcom/ss/cgpa/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/b;->h:Ljava/lang/String;

    const-class v0, Lcom/ss/cgpa/b;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/b;->i:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p0}, Ltt/g/p/f/n/b;->a(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/ss/cgpa/b;->a([B)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    sget-object v0, Lcom/ss/cgpa/b;->j:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static a()[B
    .locals 4

    const/16 v0, 0x10

    new-array v0, v0, [B

    const/16 v1, 0x87

    :goto_0
    const/16 v2, 0x97

    if-ge v1, v2, :cond_0

    add-int/lit16 v2, v1, -0x87

    int-to-byte v3, v1

    aput-byte v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private a(Lcom/ss/cgpa/b$c;[B)[B
    .locals 1

    sget-object v0, Lcom/ss/cgpa/b$b;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p2, 0x0

    goto :goto_2

    :cond_0
    array-length p1, p2

    const/16 v0, 0x20

    if-eq v0, p1, :cond_3

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->d([B)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    array-length p1, p2

    const/16 v0, 0x18

    if-eq v0, p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->c([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->d([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ss/cgpa/b;->c([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->e([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->c([B)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_2
    array-length p1, p2

    const/16 v0, 0x10

    if-eq v0, p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->c([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->d([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->c([B)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    :cond_3
    :goto_2
    return-object p2
.end method

.method private a(Lcom/ss/cgpa/b$d;[B)[B
    .locals 2

    sget-object v0, Lcom/ss/cgpa/b$b;->b:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const/16 v1, 0x8

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p2, 0x0

    goto :goto_1

    :cond_0
    array-length p1, p2

    rem-int/2addr p1, v1

    if-lez p1, :cond_2

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->d([B)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    array-length p1, p2

    if-eq v1, p1, :cond_2

    invoke-virtual {p0, p2}, Lcom/ss/cgpa/b;->c([B)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    :cond_2
    :goto_1
    return-object p2
.end method

.method public static a([B)[B
    .locals 5

    array-length v0, p0

    new-array v0, v0, [B

    invoke-static {}, Lcom/ss/cgpa/b;->a()[B

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget-byte v3, p0, v2

    array-length v4, v1

    rem-int v4, v2, v4

    aget-byte v4, v1, v4

    xor-int/2addr v3, v4

    and-int/lit16 v4, v2, 0xff

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public a([BLcom/ss/cgpa/b$c;[B)[B
    .locals 1

    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {p0, p2, p3}, Lcom/ss/cgpa/b;->a(Lcom/ss/cgpa/b$c;[B)[B

    move-result-object p2

    iget-object p3, p0, Lcom/ss/cgpa/b;->a:Ljava/lang/String;

    invoke-direct {v0, p2, p3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lcom/ss/cgpa/b;->b([BLjavax/crypto/spec/SecretKeySpec;)[B

    move-result-object p1

    return-object p1
.end method

.method public a([BLjavax/crypto/spec/SecretKeySpec;)[B
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/b;->b:Ljava/lang/String;

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/ss/cgpa/b;->i:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p1}, Ltt/g/p/f/n/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/ss/cgpa/b$c;[B)V
    .locals 1

    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {p0, p1, p2}, Lcom/ss/cgpa/b;->a(Lcom/ss/cgpa/b$c;[B)[B

    move-result-object p1

    iget-object p2, p0, Lcom/ss/cgpa/b;->a:Ljava/lang/String;

    invoke-direct {v0, p1, p2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    iput-object v0, p0, Lcom/ss/cgpa/b;->c:Ljavax/crypto/spec/SecretKeySpec;

    return-void
.end method

.method public b(Lcom/ss/cgpa/b$d;[B)V
    .locals 1

    :try_start_0
    new-instance v0, Ljavax/crypto/spec/DESKeySpec;

    invoke-direct {p0, p1, p2}, Lcom/ss/cgpa/b;->a(Lcom/ss/cgpa/b$d;[B)[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljavax/crypto/spec/DESKeySpec;-><init>([B)V

    iget-object p1, p0, Lcom/ss/cgpa/b;->d:Ljava/lang/String;

    invoke-static {p1}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/cgpa/b;->f:Ljavax/crypto/SecretKey;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/ss/cgpa/b;->i:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public b([B)[B
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/b;->c:Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p0, p1, v0}, Lcom/ss/cgpa/b;->a([BLjavax/crypto/spec/SecretKeySpec;)[B

    move-result-object p1

    return-object p1
.end method

.method public b([BLjavax/crypto/spec/SecretKeySpec;)[B
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/b;->b:Ljava/lang/String;

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/ss/cgpa/b;->i:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public c([B)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/zip/CRC32;->update([B)V

    iget-object p1, p0, Lcom/ss/cgpa/b;->g:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public d([B)Ljava/lang/String;
    .locals 0

    invoke-static {p1}, Ltt/g/p/f/n/c;->b([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public e([B)Ljava/lang/String;
    .locals 0

    invoke-static {p1}, Ltt/g/p/f/n/c;->d([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public f([B)Ljava/lang/String;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/b;->h:Ljava/lang/String;

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    invoke-static {p1}, Ltt/g/p/f/n/b;->b([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/ss/cgpa/b;->i:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public g([B)[B
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/b;->c:Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p0, p1, v0}, Lcom/ss/cgpa/b;->b([BLjavax/crypto/spec/SecretKeySpec;)[B

    move-result-object p1

    return-object p1
.end method

.method public h([B)[B
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/ss/cgpa/b;->e:Ljava/lang/String;

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    iget-object v1, p0, Lcom/ss/cgpa/b;->f:Ljavax/crypto/SecretKey;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/ss/cgpa/b;->i:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method
