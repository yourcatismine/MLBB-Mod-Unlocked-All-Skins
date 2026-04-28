.class public interface abstract annotation Lcom/benchmark/btc_annotation/BTCStrategy;
.super Ljava/lang/Object;
.source "BTCStrategy.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/benchmark/btc_annotation/BTCStrategy;
        isDynamic = true
        isSticky = false
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->CLASS:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;,
        .enum Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract dec()Ljava/lang/String;
.end method

.method public abstract isDynamic()Z
.end method

.method public abstract isSticky()Z
.end method

.method public abstract key()Ljava/lang/String;
.end method

.method public abstract owner()Ljava/lang/String;
.end method
