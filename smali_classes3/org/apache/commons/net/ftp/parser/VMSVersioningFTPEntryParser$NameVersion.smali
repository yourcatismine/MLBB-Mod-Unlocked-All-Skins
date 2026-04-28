.class Lorg/apache/commons/net/ftp/parser/VMSVersioningFTPEntryParser$NameVersion;
.super Ljava/lang/Object;
.source "VMSVersioningFTPEntryParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/net/ftp/parser/VMSVersioningFTPEntryParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NameVersion"
.end annotation


# instance fields
.field name:Ljava/lang/String;

.field versionNumber:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/net/ftp/parser/VMSVersioningFTPEntryParser$NameVersion;->name:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/apache/commons/net/ftp/parser/VMSVersioningFTPEntryParser$NameVersion;->versionNumber:I

    return-void
.end method
