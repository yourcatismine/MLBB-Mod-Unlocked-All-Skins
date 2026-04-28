.class public Lorg/jcodec/api/android/BitmapWithMetadata;
.super Ljava/lang/Object;
.source "BitmapWithMetadata.java"


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private duration:D

.field private timestamp:D


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;DD)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/android/BitmapWithMetadata;->bitmap:Landroid/graphics/Bitmap;

    iput-wide p2, p0, Lorg/jcodec/api/android/BitmapWithMetadata;->timestamp:D

    iput-wide p4, p0, Lorg/jcodec/api/android/BitmapWithMetadata;->duration:D

    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/api/android/BitmapWithMetadata;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getDuration()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/api/android/BitmapWithMetadata;->duration:D

    return-wide v0
.end method

.method public getTimestamp()D
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/api/android/BitmapWithMetadata;->timestamp:D

    return-wide v0
.end method
