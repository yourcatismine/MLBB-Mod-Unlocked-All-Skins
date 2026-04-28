.class public Lcom/benchmark/port/BXFeatureParam;
.super Ljava/lang/Object;
.source "BXFeatureParam.java"


# instance fields
.field public key:Ljava/lang/String;

.field public value:Ljava/lang/Object;

.field public value_type:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/benchmark/port/BTCFeature$BTCFeatureKind;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/benchmark/port/BXFeatureParam;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/benchmark/port/BXFeatureParam;->value_type:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    iput-object p3, p0, Lcom/benchmark/port/BXFeatureParam;->value:Ljava/lang/Object;

    return-void
.end method
