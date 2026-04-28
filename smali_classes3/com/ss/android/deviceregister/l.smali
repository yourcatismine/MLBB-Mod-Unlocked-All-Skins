.class final Lcom/ss/android/deviceregister/l;
.super Ljava/lang/Object;
.source "MigrateDetector.java"


# static fields
.field private static final a:I = 0x2

.field private static final b:I = 0x1

.field private static final c:I = 0x0

.field private static final d:I = 0x1

.field private static final e:Ljava/lang/String; = "device_register_migrate_detector"

.field private static final f:Ljava/lang/String; = "component_state"


# instance fields
.field private final g:Landroid/content/SharedPreferences;

.field private final h:Landroid/content/pm/PackageManager;

.field private final i:Landroid/content/ComponentName;

.field private final j:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "device_register_migrate_detector"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/android/deviceregister/l;->g:Landroid/content/SharedPreferences;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/deviceregister/l;->h:Landroid/content/pm/PackageManager;

    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/ss/android/deviceregister/AActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/ss/android/deviceregister/l;->i:Landroid/content/ComponentName;

    invoke-direct {p0}, Lcom/ss/android/deviceregister/l;->d()Z

    move-result p1

    iput-boolean p1, p0, Lcom/ss/android/deviceregister/l;->j:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MigrateDetector#constructor migrate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    return-void
.end method

.method private static a(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const-string p0, "UNKNOWN"

    return-object p0

    :cond_0
    const-string p0, "STATE_DISABLED"

    return-object p0

    :cond_1
    const-string p0, "STATE_ENABLED"

    return-object p0

    :cond_2
    const-string p0, "STATE_DEFAULT"

    return-object p0
.end method

.method private c()I
    .locals 2

    iget-object v0, p0, Lcom/ss/android/deviceregister/l;->h:Landroid/content/pm/PackageManager;

    iget-object v1, p0, Lcom/ss/android/deviceregister/l;->i:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v0

    return v0
.end method

.method private d()Z
    .locals 5

    invoke-direct {p0}, Lcom/ss/android/deviceregister/l;->c()I

    move-result v0

    iget-object v1, p0, Lcom/ss/android/deviceregister/l;->g:Landroid/content/SharedPreferences;

    const-string v2, "component_state"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "MigrateDetector#isMigrateInternal cs="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ss/android/deviceregister/l;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ss="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/ss/android/deviceregister/l;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    if-nez v0, :cond_0

    const/4 v0, 0x2

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v3
.end method


# virtual methods
.method a()V
    .locals 4

    const-string v0, "MigrateDetector#disableComponent"

    invoke-static {v0}, Lcom/ss/android/common/util/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/l;->h:Landroid/content/pm/PackageManager;

    iget-object v1, p0, Lcom/ss/android/deviceregister/l;->i:Landroid/content/ComponentName;

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    iget-object v0, p0, Lcom/ss/android/deviceregister/l;->g:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "component_state"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/deviceregister/l;->j:Z

    return v0
.end method
