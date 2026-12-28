.class Lcom/focus/launcher/SettingsActivity$41;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/SettingsActivity;->pickLanguage()V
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

    .line 424
    iput-object p1, p0, Lcom/focus/launcher/SettingsActivity$41;->this$0:Lcom/focus/launcher/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 427
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 428
    iget-object p1, p0, Lcom/focus/launcher/SettingsActivity$41;->this$0:Lcom/focus/launcher/SettingsActivity;

    sget-object v0, Lcom/focus/launcher/LocaleHelper;->CODES:[Ljava/lang/String;

    aget-object p2, v0, p2

    invoke-static {p1, p2}, Lcom/focus/launcher/SettingsActivity;->access$2300(Lcom/focus/launcher/SettingsActivity;Ljava/lang/String;)V

    .line 429
    return-void
.end method
