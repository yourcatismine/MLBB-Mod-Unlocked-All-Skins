.class public interface abstract annotation Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;
.super Ljava/lang/Object;
.source "InternalApi.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/AnnotationDefault;
    value = .subannotation Lcom/bytedance/ttgame/library/api_common/annotations/InternalApi;
        value = "\u4f60\u4f7f\u7528\u5230\u4e86 GSDK \u7684\u5185\u90e8 API\uff0c\u8fd9\u4e9b API \u4ec5\u4ec5\u7528\u4e8e\u5185\u90e8\u4f7f\u7528\uff0c\u6e38\u620f\u8bf7\u4e0d\u8981\u8c03\u7528\u3002"
    .end subannotation
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->RUNTIME:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Ljava/lang/annotation/Target;
    value = {
        .enum Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;,
        .enum Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;
    }
.end annotation


# virtual methods
.method public abstract value()Ljava/lang/String;
.end method
