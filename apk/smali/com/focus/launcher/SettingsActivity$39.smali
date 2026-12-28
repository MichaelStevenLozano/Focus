.class Lcom/focus/launcher/SettingsActivity$39;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->addSwitchRow(Ljava/lang/String;Ljava/lang/String;ZLcom/focus/launcher/SettingsActivity$ValueSetter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/SettingsActivity;

.field final synthetic val$setter:Lcom/focus/launcher/SettingsActivity$ValueSetter;


# direct methods
.method constructor <init>(Lcom/focus/launcher/SettingsActivity;Lcom/focus/launcher/SettingsActivity$ValueSetter;)V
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

    .line 406
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$39;->this$0:Lcom/focus/launcher/SettingsActivity;

    iput-object p2, p0, Lcom/focus/launcher/SettingsActivity$39;->val$setter:Lcom/focus/launcher/SettingsActivity$ValueSetter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 409
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$39;->val$setter:Lcom/focus/launcher/SettingsActivity$ValueSetter;

    invoke-interface {p1, p2}, Lcom/focus/launcher/SettingsActivity$ValueSetter;->set(Z)V

    .line 410
    return-void
.end method
