.class public Ltt/g/p/f/n/c;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static a()Ljava/security/MessageDigest;
    .locals 1

    const-string v0, "MD5"

    invoke-static {v0}, Ltt/g/p/f/n/c;->a(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Ljava/security/MessageDigest;
    .locals 1

    :try_start_0
    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static a([B)[B
    .locals 1

    invoke-static {}, Ltt/g/p/f/n/c;->a()Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static b([B)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Ltt/g/p/f/n/c;->a([B)[B

    move-result-object p0

    invoke-static {p0}, Ltt/g/p/f/n/b;->b([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b()Ljava/security/MessageDigest;
    .locals 1

    const-string v0, "SHA-1"

    invoke-static {v0}, Ltt/g/p/f/n/c;->a(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    return-object v0
.end method

.method public static b(Ljava/lang/String;)[B
    .locals 0

    invoke-static {p0}, Ltt/g/p/f/n/d;->a(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Ltt/g/p/f/n/c;->a([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Ltt/g/p/f/n/c;->b(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Ltt/g/p/f/n/b;->b([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c([B)[B
    .locals 1

    invoke-static {}, Ltt/g/p/f/n/c;->b()Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static d([B)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Ltt/g/p/f/n/c;->c([B)[B

    move-result-object p0

    invoke-static {p0}, Ltt/g/p/f/n/b;->b([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
