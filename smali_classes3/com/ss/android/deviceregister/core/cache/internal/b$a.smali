.class interface abstract Lcom/ss/android/deviceregister/core/cache/internal/b$a;
.super Ljava/lang/Object;
.source "CacheHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/android/deviceregister/core/cache/internal/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L:Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract checkValid(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "L;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract getCache()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()T",
            "L;"
        }
    .end annotation
.end method

.method public abstract isValueEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "L;",
            "T",
            "L;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract load(Ljava/lang/Object;Ljava/lang/Object;Lcom/ss/android/deviceregister/core/cache/internal/b;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "L;",
            "T",
            "L;",
            "Lcom/ss/android/deviceregister/core/cache/internal/b;",
            ")T",
            "L;"
        }
    .end annotation
.end method

.method public abstract restoreCache(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "L;",
            ")V"
        }
    .end annotation
.end method
