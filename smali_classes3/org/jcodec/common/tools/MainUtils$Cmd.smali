.class public Lorg/jcodec/common/tools/MainUtils$Cmd;
.super Ljava/lang/Object;
.source "MainUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/tools/MainUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Cmd"
.end annotation


# instance fields
.field public args:[Ljava/lang/String;

.field private longArgFlags:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public longFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private shortArgFlags:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public shortFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;[Ljava/util/Map;[Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    iput-object p1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iput-object p2, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    iput-object p4, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    iput-object p5, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    return-void
.end method

.method private getBooleanFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/Boolean;",
            ")",
            "Ljava/lang/Boolean;"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "false"

    if-eqz v0, :cond_1

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_2
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private getDoubleFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/Double;",
            ")",
            "Ljava/lang/Double;"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p4, Ljava/lang/Double;

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p4, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p4, Ljava/lang/Double;

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p4, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object p4
.end method

.method private getEnumFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "TT;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p5}, Ljava/util/EnumSet;->allOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/EnumSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Enum;

    invoke-virtual {p3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    return-object p3

    :cond_2
    const/4 p1, 0x0

    return-object p1

    :cond_3
    return-object p4
.end method

.method private getIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/Integer;",
            ")",
            "Ljava/lang/Integer;"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p4, Ljava/lang/Integer;

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p4, p1}, Ljava/lang/Integer;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p4, Ljava/lang/Integer;

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p4, p1}, Ljava/lang/Integer;-><init>(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object p4
.end method

.method private getLongFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/Long;",
            ")",
            "Ljava/lang/Long;"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p4, Ljava/lang/Long;

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p4, p1}, Ljava/lang/Long;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p4, Ljava/lang/Long;

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p4, p1}, Ljava/lang/Long;-><init>(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object p4
.end method

.method private getMultiIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;[I)[I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "[I)[I"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_0
    const-string p2, ","

    invoke-static {p1, p2}, Lorg/jcodec/common/StringUtils;->splitS(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p2, p1

    new-array p2, p2, [I

    const/4 p3, 0x0

    :goto_1
    array-length p4, p1

    if-ge p3, p4, :cond_1

    aget-object p4, p1, p3

    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    aput p4, p2, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_1
    return-object p2

    :cond_2
    return-object p4
.end method

.method private getStringFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getLongName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object p4, p1

    check-cast p4, Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Lorg/jcodec/common/tools/MainUtils$Flag;->getShortName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object p4, p1

    check-cast p4, Ljava/lang/String;

    :cond_1
    :goto_0
    return-object p4
.end method


# virtual methods
.method public argsLength()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getArg(I)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getBooleanFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {p0, v0, v1, p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Boolean;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p0, v0, p1, p2, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBooleanFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Double;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getDoubleFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getDoubleFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Double;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getDoubleFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getDoubleFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getDoubleFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getEnumFlag(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v2, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v4, 0x0

    move-object v0, p0

    move-object v3, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getEnumFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "TT;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v2, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getEnumFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(I",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v2, v0, p1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object v3, v0, p1

    const/4 v5, 0x0

    move-object v1, p0

    move-object v4, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getEnumFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getEnumFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Enum<",
            "TT;>;>(I",
            "Lorg/jcodec/common/tools/MainUtils$Flag;",
            "TT;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v2, v0, p1

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object v3, v0, p1

    move-object v1, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getEnumFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public getIntegerFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Integer;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getIntegerFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getIntegerFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Integer;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getLongFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Long;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLongFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLongFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Long;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLongFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getMultiIntegerFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)[I
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v2, 0x0

    new-array v2, v2, [I

    invoke-direct {p0, v0, v1, p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getMultiIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;[I)[I

    move-result-object p1

    return-object p1
.end method

.method public getMultiIntegerFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;[I)[I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getMultiIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;[I)[I

    move-result-object p1

    return-object p1
.end method

.method public getMultiIntegerFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)[I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    const/4 v1, 0x0

    new-array v1, v1, [I

    invoke-direct {p0, v0, p1, p2, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getMultiIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;[I)[I

    move-result-object p1

    return-object p1
.end method

.method public getMultiIntegerFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;[I)[I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getMultiIntegerFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;[I)[I

    move-result-object p1

    return-object p1
.end method

.method public getStringFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStringFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longFlags:Ljava/util/Map;

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortFlags:Ljava/util/Map;

    invoke-direct {p0, v0, v1, p1, p2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStringFlagI(ILorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, p2, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStringFlagID(ILorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->longArgFlags:[Ljava/util/Map;

    aget-object v0, v0, p1

    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->shortArgFlags:[Ljava/util/Map;

    aget-object p1, v1, p1

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagInternal(Ljava/util/Map;Ljava/util/Map;Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public popArg()V
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    const/4 v1, 0x1

    array-length v2, v0

    invoke-static {v0, v1, v2}, Lorg/jcodec/platform/Platform;->copyOfRangeO([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    return-void
.end method
