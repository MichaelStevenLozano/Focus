.class Lcom/focus/launcher/SettingsActivity$44;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->cityPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$search:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 613
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$44;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$44;->val$search:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 616
    const/4 p1, 0x3

    if-eq p2, p1, :cond_1

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    goto :goto_0

    .line 620
    :cond_0
    const/4 p1, 0x0

    return p1

    .line 617
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$44;->val$search:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 618
    const/4 p1, 0x1

    return p1
.end method
