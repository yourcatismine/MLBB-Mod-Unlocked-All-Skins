.class public Lcom/bytedance/apm/battery/dao/b;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DBHelper.java"


# static fields
.field public static final BATTERY_COL_ACCUMULATION:Ljava/lang/String; = "accumulation"

.field public static final BATTERY_COL_MAIN_PROCESS:Ljava/lang/String; = "main_process"

.field public static final BATTERY_COL_PROCESS_NAME:Ljava/lang/String; = "process"

.field public static final BATTERY_COL_SCENE:Ljava/lang/String; = "scene"

.field public static final BATTERY_COL_SOURCE:Ljava/lang/String; = "source"

.field public static final BATTERY_COL_STATUS:Ljava/lang/String; = "status"

.field public static final COL_DELETE:Ljava/lang/String; = "delete_flag"

.field public static final COL_EXTRA1:Ljava/lang/String; = "extra1"

.field public static final COL_EXTRA2:Ljava/lang/String; = "extra2"

.field public static final COL_EXTRA3:Ljava/lang/String; = "extra3"

.field public static final COL_EXTRA4:Ljava/lang/String; = "extra4"

.field public static final COL_FRONT:Ljava/lang/String; = "front"

.field public static final COL_ID:Ljava/lang/String; = "_id"

.field public static final COL_SID:Ljava/lang/String; = "sid"

.field public static final COL_TIME:Ljava/lang/String; = "timestamp"

.field public static final COL_TYPE:Ljava/lang/String; = "type"

.field public static final COL_VERSION_ID:Ljava/lang/String; = "version_id"

.field public static final DB_NAME:Ljava/lang/String; = "apm_monitor_t1.db"

.field public static final DB_VERSION:I = 0x2

.field public static final T_BATTERY:Ljava/lang/String; = "t_battery"

.field private static final a:Ljava/lang/String; = "DBHelper"

.field private static final b:Ljava/lang/String; = "CREATE TABLE t_battery ( _id INTEGER PRIMARY KEY AUTOINCREMENT, version_id Integer, front Integer, timestamp Integer, type TEXT, status Integer, scene TEXT, accumulation Integer, source TEXT, delete_flag Integer DEFAULT 0, process TEXT, main_process Integer, sid TEXT, extra1 TEXT, extra2 TEXT, extra3 TEXT, extra4 TEXT  )"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, p2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    :try_start_0
    const-string v0, "CREATE TABLE t_battery ( _id INTEGER PRIMARY KEY AUTOINCREMENT, version_id Integer, front Integer, timestamp Integer, type TEXT, status Integer, scene TEXT, accumulation Integer, source TEXT, delete_flag Integer DEFAULT 0, process TEXT, main_process Integer, sid TEXT, extra1 TEXT, extra2 TEXT, extra3 TEXT, extra4 TEXT  )"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Updating table from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "DBHelper"

    invoke-static {v0, p3}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p3, 0x2

    if-ge p2, p3, :cond_1

    :try_start_0
    const-string p2, "DROP TABLE IF EXISTS local_monitor_log"

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS t_apiall"

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS local_monitor_version"

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
