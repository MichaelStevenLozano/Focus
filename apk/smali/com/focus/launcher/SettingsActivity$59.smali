.class Lcom/focus/launcher/SettingsActivity$59;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->showWellbeing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$info:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Landroid/widget/TextView;)V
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

    .line 1043
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$59;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$59;->val$info:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1046
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$59;->this$0:Lcom/focus/launcher/SettingsActivity;

    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$59;->val$info:Landroid/widget/TextView;

    invoke-static {p1, v0}, Lcom/focus/launcher/SettingsActivity;->access$2700(Lcom/focus/launcher/SettingsActivity;Landroid/widget/TextView;)V

    .line 1047
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$59;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 1048
    return-void
.end method
