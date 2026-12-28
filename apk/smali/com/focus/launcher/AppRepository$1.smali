.class Lcom/focus/launcher/AppRepository$1;
.super Ljava/lang/Object;
.source "AppRepository.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppRepository;->load(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/focus/launcher/AppEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$collator:Ljava/text/Collator;


# direct methods
.method constructor <init>(Ljava/text/Collator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/focus/launcher/AppRepository$1;->val$collator:Ljava/text/Collator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/focus/launcher/AppEntry;Lcom/focus/launcher/AppEntry;)I
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/focus/launcher/AppRepository$1;->val$collator:Ljava/text/Collator;

    iget-object v1, p1, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-static {v1}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p2, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    invoke-static {v2}, Lcom/focus/launcher/AppRepository;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 53
    if-eqz v0, :cond_0

    .line 54
    return v0

    .line 56
    :cond_0
    iget-object p1, p1, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    iget-object p2, p2, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 49
    check-cast p1, Lcom/focus/launcher/AppEntry;

    check-cast p2, Lcom/focus/launcher/AppEntry;

    invoke-virtual {p0, p1, p2}, Lcom/focus/launcher/AppRepository$1;->compare(Lcom/focus/launcher/AppEntry;Lcom/focus/launcher/AppEntry;)I

    move-result p1

    return p1
.end method
