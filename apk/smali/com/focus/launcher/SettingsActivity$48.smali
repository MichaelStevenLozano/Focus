.class Lcom/focus/launcher/SettingsActivity$48;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->pickFontWeight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 704
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$48;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 707
    iget-object v0, p0, Lcom/focus/launcher/SettingsActivity$48;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {v0, p2}, Lcom/focus/launcher/Prefs;->setFontWeightLevel(Landroid/content/Context;I)V

    .line 708
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 709
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$48;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-static {p1}, Lcom/focus/launcher/SettingsActivity;->access$000(Lcom/focus/launcher/SettingsActivity;)V

    .line 710
    return-void
.end method
