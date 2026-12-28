.class public final Lcom/focus/launcher/TasksStore;
.super Ljava/lang/Object;
.source "TasksStore.java"


# static fields
.field private static final FILE:Ljava/lang/String; = "focus_tasks"

.field private static final KEY:Ljava/lang/String; = "tasks_json"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method public static add(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/focus/launcher/Task;
    .locals 4

    .line 104
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 105
    new-instance v1, Lcom/focus/launcher/Task;

    invoke-direct {v1}, Lcom/focus/launcher/Task;-><init>()V

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/focus/launcher/Task;->id:J

    .line 107
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    .line 108
    if-eqz p2, :cond_desc_ok

    const-string p2, ""

    goto :goto_desc_done

    :cond_desc_ok
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_desc_done
    iput-object p2, v1, Lcom/focus/launcher/Task;->desc:Ljava/lang/String;

    .line 109
    const/4 p1, 0x0

    iput-boolean p1, v1, Lcom/focus/launcher/Task;->done:Z

    .line 109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/focus/launcher/Task;->createdAt:J

    .line 110
    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/focus/launcher/Task;->completedAt:J

    .line 111
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-static {p0, v0}, Lcom/focus/launcher/TasksStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 113
    return-object v1
.end method

.method public static load(Landroid/content/Context;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/focus/launcher/Task;",
            ">;"
        }
    .end annotation

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 29
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "tasks_json"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 30
    if-nez p0, :cond_0

    .line 31
    return-object v0

    .line 34
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 35
    const/4 p0, 0x0

    move v2, p0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 36
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 37
    if-nez v3, :cond_1

    .line 38
    goto :goto_1

    .line 40
    :cond_1
    new-instance v4, Lcom/focus/launcher/Task;

    invoke-direct {v4}, Lcom/focus/launcher/Task;-><init>()V

    .line 41
    const-string v5, "id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/focus/launcher/Task;->id:J

    .line 42
    const-string v5, "text"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    .line 42
    const-string v5, "desc"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/focus/launcher/Task;->desc:Ljava/lang/String;

    .line 43
    const-string v5, "done"

    invoke-virtual {v3, v5, p0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, v4, Lcom/focus/launcher/Task;->done:Z

    .line 44
    const-string v5, "createdAt"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/focus/launcher/Task;->createdAt:J

    .line 45
    const-string v5, "completedAt"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/focus/launcher/Task;->completedAt:J

    .line 46
    iget-object v3, v4, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 47
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 51
    :cond_3
    goto :goto_2

    .line 50
    :catch_0
    move-exception p0

    .line 52
    :goto_2
    return-object v0
.end method

.method public static pendingCount(Landroid/content/Context;)I
    .locals 2

    .line 151
    nop

    .line 152
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Task;

    .line 153
    iget-boolean v1, v1, Lcom/focus/launcher/Task;->done:Z

    if-nez v1, :cond_0

    .line 154
    add-int/lit8 v0, v0, 0x1

    .line 156
    :cond_0
    goto :goto_0

    .line 157
    :cond_1
    return v0
.end method

.method public static remove(Landroid/content/Context;J)V
    .locals 4

    .line 128
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 129
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 130
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/Task;

    iget-wide v2, v2, Lcom/focus/launcher/Task;->id:J

    cmp-long v2, v2, p1

    if-nez v2, :cond_0

    .line 131
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 132
    invoke-static {p0, v0}, Lcom/focus/launcher/TasksStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 133
    return-void

    .line 129
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 136
    :cond_1
    return-void
.end method

.method public static save(Landroid/content/Context;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/focus/launcher/Task;",
            ">;)V"
        }
    .end annotation

    .line 56
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 58
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Task;

    .line 59
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 60
    const-string v3, "id"

    iget-wide v4, v1, Lcom/focus/launcher/Task;->id:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 61
    const-string v3, "text"

    iget-object v4, v1, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 61
    const-string v3, "desc"

    iget-object v4, v1, Lcom/focus/launcher/Task;->desc:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 62
    const-string v3, "done"

    iget-boolean v4, v1, Lcom/focus/launcher/Task;->done:Z

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 63
    const-string v3, "createdAt"

    iget-wide v4, v1, Lcom/focus/launcher/Task;->createdAt:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 64
    const-string v3, "completedAt"

    iget-wide v4, v1, Lcom/focus/launcher/Task;->completedAt:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 65
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    goto :goto_0

    .line 68
    :cond_0
    goto :goto_1

    .line 67
    :catch_0
    move-exception p1

    .line 69
    :goto_1
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "tasks_json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 70
    return-void
.end method

.method public static search(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/focus/launcher/Task;",
            ">;"
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 162
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 165
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 166
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->sorted(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Task;

    .line 167
    iget-object v2, v1, Lcom/focus/launcher/Task;->text:Ljava/lang/String;

    invoke-static {v2}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 168
    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_desc_try

    goto :cond_hit

    :cond_desc_try
    iget-object v2, v1, Lcom/focus/launcher/Task;->desc:Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-static {v2}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 169
    :cond_hit
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    :cond_1
    goto :goto_0

    .line 172
    :cond_2
    return-object v0

    .line 163
    :cond_3
    :goto_1
    return-object v0
.end method

.method public static sorted(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/focus/launcher/Task;",
            ">;"
        }
    .end annotation

    .line 73
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 76
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/Task;

    .line 77
    iget-boolean v3, v2, Lcom/focus/launcher/Task;->done:Z

    if-eqz v3, :cond_0

    .line 78
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 80
    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    :goto_1
    goto :goto_0

    .line 83
    :cond_1
    new-instance p0, Lcom/focus/launcher/TasksStore$1;

    invoke-direct {p0}, Lcom/focus/launcher/TasksStore$1;-><init>()V

    .line 89
    new-instance v2, Lcom/focus/launcher/TasksStore$2;

    invoke-direct {v2}, Lcom/focus/launcher/TasksStore$2;-><init>()V

    .line 95
    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 96
    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 97
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 98
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 99
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 100
    return-object p0
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 24
    const-string v0, "focus_tasks"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static toggle(Landroid/content/Context;J)V
    .locals 5

    .line 139
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 140
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/Task;

    .line 141
    iget-wide v3, v2, Lcom/focus/launcher/Task;->id:J

    cmp-long v3, v3, p1

    if-nez v3, :cond_1

    .line 142
    iget-boolean p1, v2, Lcom/focus/launcher/Task;->done:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, v2, Lcom/focus/launcher/Task;->done:Z

    .line 143
    iget-boolean p1, v2, Lcom/focus/launcher/Task;->done:Z

    if-eqz p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    goto :goto_1

    :cond_0
    const-wide/16 p1, 0x0

    :goto_1
    iput-wide p1, v2, Lcom/focus/launcher/Task;->completedAt:J

    .line 144
    invoke-static {p0, v0}, Lcom/focus/launcher/TasksStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 145
    return-void

    .line 147
    :cond_1
    goto :goto_0

    .line 148
    :cond_2
    return-void
.end method

.method public static update(Landroid/content/Context;Lcom/focus/launcher/Task;)V
    .locals 6

    .line 117
    invoke-static {p0}, Lcom/focus/launcher/TasksStore;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 118
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 119
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/focus/launcher/Task;

    iget-wide v2, v2, Lcom/focus/launcher/Task;->id:J

    iget-wide v4, p1, Lcom/focus/launcher/Task;->id:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    .line 120
    invoke-interface {v0, v1, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 121
    invoke-static {p0, v0}, Lcom/focus/launcher/TasksStore;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 122
    return-void

    .line 118
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 125
    :cond_1
    return-void
.end method
