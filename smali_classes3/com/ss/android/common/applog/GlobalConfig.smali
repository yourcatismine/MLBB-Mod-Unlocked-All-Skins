.class public Lcom/ss/android/common/applog/GlobalConfig;
.super Ljava/lang/Object;
.source "GlobalConfig.java"


# instance fields
.field private googleId:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private region:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ss/android/common/applog/GlobalConfig;->googleId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ss/android/common/applog/GlobalConfig;->language:Ljava/lang/String;

    iput-object p3, p0, Lcom/ss/android/common/applog/GlobalConfig;->region:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getGoogleId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/GlobalConfig;->googleId:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/GlobalConfig;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getRegion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/GlobalConfig;->region:Ljava/lang/String;

    return-object v0
.end method
