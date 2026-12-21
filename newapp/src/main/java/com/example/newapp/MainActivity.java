package com.example.newapp;

import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import java.util.ArrayList;

public class MainActivity extends AppCompatActivity {
    private static final int BG=Color.rgb(11,9,18), CARD=Color.rgb(25,20,36),
        PURPLE=Color.rgb(155,109,255), MUTED=Color.rgb(170,163,184),
        WHITE=Color.WHITE, GREEN=Color.rgb(89,205,145);
    private final ArrayList<String> tabs=new ArrayList<>();
    private final ArrayList<String> challenges=new ArrayList<>();
    private String selected="Home", auth="Welcome", name="VYBE Member", rankFilter="Global";
    private boolean activityRunning=false;
    private int activityMinutes=0, joined=0;
    private LinearLayout root, content;
    private TextView headerTitle;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().setStatusBarColor(BG);
        getWindow().setNavigationBarColor(CARD);
        tabs.add("Home"); tabs.add("Activity"); tabs.add("Challenges");
        tabs.add("Ranks"); tabs.add("Profile");
        challenges.add("Daily Steps"); challenges.add("Running Rookie");
        challenges.add("Consistency");
        render();
    }

    private int d(float n){return (int)(n*getResources().getDisplayMetrics().density+.5f);}
    private GradientDrawable shape(int color,int radius){
        GradientDrawable g=new GradientDrawable();g.setColor(color);g.setCornerRadius(d(radius));return g;
    }
    private GradientDrawable outline(int color,int radius){
        GradientDrawable g=shape(color,radius);g.setStroke(d(1),Color.argb(28,255,255,255));return g;
    }
    private TextView txt(String s,int size,int color,boolean bold){
        TextView t=new TextView(this);t.setText(s);t.setTextSize(size);t.setTextColor(color);
        if(bold)t.setTypeface(Typeface.DEFAULT,Typeface.BOLD);return t;
    }
    private LinearLayout col(){LinearLayout l=new LinearLayout(this);l.setOrientation(1);return l;}
    private LinearLayout row(){LinearLayout l=new LinearLayout(this);l.setOrientation(0);l.setGravity(Gravity.CENTER_VERTICAL);return l;}
    private LinearLayout.LayoutParams lp(int w,int h){return new LinearLayout.LayoutParams(w<0?w:d(w),h<0?h:d(h));}
    private void gap(LinearLayout p,int h){p.addView(new View(this),lp(1,h));}
    private void addText(LinearLayout p,String s,int size,int color,boolean bold){p.addView(txt(s,size,color,bold));}
    private LinearLayout card(LinearLayout parent){
        LinearLayout c=col();c.setPadding(d(17),d(17),d(17),d(17));c.setBackground(outline(CARD,18));
        LinearLayout.LayoutParams p=lp(-1,-2);p.bottomMargin=d(12);parent.addView(c,p);return c;
    }
    private Button button(String label,boolean primary){
        Button b=new Button(this);b.setText(label);b.setTextColor(WHITE);b.setTextSize(14);b.setAllCaps(false);
        b.setBackground(primary?shape(PURPLE,14):outline(CARD,14));return b;
    }
    private void render(){
        root=col();root.setBackgroundColor(BG);root.setPadding(d(20),d(18),d(20),d(10));
        if(auth.equals("Welcome")){buildWelcome();setContentView(root);return;}
        if(!auth.equals("App")){buildAuth();setContentView(root);return;}
        LinearLayout brand=row();
        TextView bolt=txt("ϟ",27,PURPLE,true);brand.addView(bolt);
        TextView logo=txt(" VYBE",21,WHITE,true);brand.addView(logo);
        TextView spacer=txt("",12,WHITE,false);brand.addView(spacer,new LinearLayout.LayoutParams(0,d(1),1));
        TextView notif=txt("♧",22,MUTED,true);notif.setOnClickListener(v->toast("You're all caught up!"));brand.addView(notif);
        root.addView(brand);
        headerTitle=txt(pageTitle(),27,WHITE,true);
        LinearLayout.LayoutParams hp=lp(-1,-2);hp.topMargin=d(24);root.addView(headerTitle,hp);
        TextView sub=txt(pageSubtitle(),13,MUTED,false);LinearLayout.LayoutParams sp=lp(-1,-2);sp.topMargin=d(5);root.addView(sub,sp);
        ScrollView scroll=new ScrollView(this);content=col();LinearLayout.LayoutParams cp=lp(-1,-1);cp.topMargin=d(20);
        scroll.addView(content);root.addView(scroll,new LinearLayout.LayoutParams(-1,0,1));
        buildPage();
        LinearLayout nav=row();nav.setBackground(shape(CARD,18));nav.setPadding(d(4),d(6),d(4),d(5));
        String[] icons={"⌂","↗","⚑","♛","◎"};
        for(int i=0;i<tabs.size();i++){
            final String tab=tabs.get(i);boolean active=selected.equals(tab);
            LinearLayout item=col();item.setGravity(Gravity.CENTER);item.setPadding(0,d(5),0,d(3));
            TextView ic=txt(icons[i],21,active?PURPLE:MUTED,true);ic.setGravity(Gravity.CENTER);
            TextView label=txt(tab,10,active?PURPLE:MUTED,active);label.setGravity(Gravity.CENTER);
            item.addView(ic);item.addView(label);item.setOnClickListener(v->{selected=tab;render();});
            nav.addView(item,new LinearLayout.LayoutParams(0,d(52),1));
        }
        LinearLayout.LayoutParams np=lp(-1,62);np.topMargin=d(9);root.addView(nav,np);
        setContentView(root);
    }
    private String pageTitle(){
        switch(selected){case "Activity":return "Your Activity";case "Challenges":return "Challenges";
            case "Ranks":return "Leaderboard";case "Profile":return "My Profile";default:return "Good evening 👋";}
    }
    private String pageSubtitle(){
        switch(selected){case "Activity":return "Track every move and every kilometre.";
            case "Challenges":return "Push yourself. Earn rewards.";case "Ranks":return "See how you rank against the world.";
            case "Profile":return "Your journey. Your achievements.";default:return "Every step counts. Make today yours.";}
    }
    private void buildPage(){
        switch(selected){case "Activity":activityPage();break;case "Challenges":challengesPage();break;
            case "Ranks":ranksPage();break;case "Profile":profilePage();break;default:homePage();}
    }
    private void homePage(){
        LinearLayout hero=card(content);hero.setBackground(new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{Color.rgb(53,32,82),CARD}));hero.addView(txt("YOUR CURRENT LEVEL",11,MUTED,true));
        gap(hero,8);hero.addView(txt("LEVEL 01",28,WHITE,true));gap(hero,14);
        ProgressBar progress=new ProgressBar(this,null,android.R.attr.progressBarStyleHorizontal);
        progress.setMax(1000);progress.setProgress(250);progress.setProgressTintList(android.content.res.ColorStateList.valueOf(PURPLE));
        hero.addView(progress,lp(-1,8));gap(hero,8);hero.addView(txt("250 / 1,000 XP to Level 2",11,MUTED,false));
        section("TODAY'S ACTIVITY");
        LinearLayout stats=row();stats.addView(stat("0","Steps","Goal: 10,000"),new LinearLayout.LayoutParams(0,d(112),1));
        View sep=new View(this);stats.addView(sep,lp(10,1));stats.addView(stat("0.0","Distance","Kilometres"),new LinearLayout.LayoutParams(0,d(112),1));content.addView(stats);
        LinearLayout stats2=row();stats2.addView(stat("0","Tokens","VYBE balance"),new LinearLayout.LayoutParams(0,d(112),1));
        View sep2=new View(this);stats2.addView(sep2,lp(10,1));stats2.addView(stat("0","Streak","Days in a row"),new LinearLayout.LayoutParams(0,d(112),1));
        LinearLayout.LayoutParams s2=lp(-1,-2);s2.topMargin=d(10);content.addView(stats2,s2);
        section("DAILY OBJECTIVE");LinearLayout objective=card(content);objective.addView(txt("⚑  Take your first 10,000 steps",15,WHITE,true));
        gap(objective,7);objective.addView(txt("Reward: 30 VYBE Tokens",12,PURPLE,true));
        Button start=button(activityRunning?"Activity in progress":"Start an activity",true);
        start.setOnClickListener(v->{selected="Activity";activityRunning=true;render();});content.addView(start,lp(-1,50));
    }
    private LinearLayout stat(String value,String title,String detail){
        LinearLayout c=col();c.setPadding(d(14),d(13),d(10),d(12));c.setBackground(outline(CARD,16));
        c.addView(txt(value,24,WHITE,true));gap(c,3);c.addView(txt(title,12,WHITE,true));gap(c,3);c.addView(txt(detail,10,PURPLE,false));return c;
    }
    private void section(String s){gap(content,20);TextView t=txt(s,12,WHITE,true);t.setLetterSpacing(.08f);content.addView(t);gap(content,10);}
    private void activityPage(){
        LinearLayout c=card(content);c.addView(txt("TODAY'S MOVEMENT",11,MUTED,true));gap(c,8);
        c.addView(txt("0",35,WHITE,true));c.addView(txt("STEPS",11,MUTED,true));gap(c,13);
        c.addView(txt("Distance     0.0 km       Duration     "+activityMinutes+" min",12,MUTED,false));
        LinearLayout map=card(content);map.setGravity(Gravity.CENTER);gap(map,12);
        map.addView(txt("⌖",43,PURPLE,true));gap(map,8);map.addView(txt("Your activity map",16,WHITE,true));
        map.addView(txt("GPS route tracking will be connected later.",12,MUTED,false));
        section("ACTIVITY MODES");LinearLayout modes=row();
        modes.addView(mode("♧","Walking"),new LinearLayout.LayoutParams(0,d(80),1));
        modes.addView(new View(this),lp(10,1));modes.addView(mode("➤","Running"),new LinearLayout.LayoutParams(0,d(80),1));content.addView(modes);
        section("SESSION");TextView status=txt(activityRunning?"Activity is in progress":"Ready when you are",14,activityRunning?GREEN:MUTED,true);content.addView(status);gap(content,10);
        Button toggle=button(activityRunning?"Finish activity":"Start activity",true);toggle.setOnClickListener(v->{
            if(activityRunning){activityRunning=false;activityMinutes+=1;toast("Activity saved locally.");}
            else activityRunning=true;render();
        });content.addView(toggle,lp(-1,50));
    }
    private LinearLayout mode(String icon,String label){LinearLayout c=col();c.setGravity(Gravity.CENTER);c.setBackground(outline(CARD,15));
        c.addView(txt(icon,25,PURPLE,true));c.addView(txt(label,13,WHITE,true));return c;}
    private void challengesPage(){
        addText(content,"Complete challenges and collect VYBE tokens.",13,MUTED,false);
        challenge("Daily Steps","Reach 10,000 steps today.","30 Tokens","♧");
        challenge("Running Rookie","Complete your first 2 km run.","25 Tokens","➤");
        challenge("Consistency","Stay active for 7 consecutive days.","50 Tokens","♨");
        gap(content,6);content.addView(txt("Joined challenges: "+joined,12,PURPLE,true));
    }
    private void challenge(String title,String desc,String reward,String icon){
        LinearLayout c=card(content);LinearLayout r=row();r.addView(txt(icon,27,PURPLE,true));
        LinearLayout labels=col();labels.setPadding(d(12),0,0,0);labels.addView(txt(title,15,WHITE,true));
        gap(labels,5);labels.addView(txt(desc,12,MUTED,false));gap(labels,6);labels.addView(txt("Reward: "+reward,12,PURPLE,true));
        r.addView(labels,new LinearLayout.LayoutParams(0,-2,1));c.addView(r);gap(c,12);
        Button join=button("Join challenge",false);join.setOnClickListener(v->{joined++;join.setText("Joined ✓");join.setEnabled(false);toast(title+" added to your challenges");});c.addView(join,lp(-1,42));
    }
    private void ranksPage(){
        LinearLayout filters=row();String[] fs={"Global","Country","Friends"};
        for(String f:fs){Button b=button(f,rankFilter.equals(f));b.setTextSize(11);b.setOnClickListener(v->{rankFilter=f;render();});
            LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(0,d(42),1);p.rightMargin=d(5);filters.addView(b,p);}
        content.addView(filters);section("YOUR RANKING");
        LinearLayout trophy=card(content);trophy.setGravity(Gravity.CENTER);gap(trophy,8);
        trophy.addView(txt("♛",48,PURPLE,true));trophy.addView(txt("TOP 100",24,WHITE,true));
        trophy.addView(txt("Compete. Progress. Rise.",12,MUTED,false));gap(trophy,10);
        trophy.addView(txt(rankFilter+" rankings will appear here.",13,MUTED,false));
        LinearLayout info=card(content);info.addView(txt("Leaderboard preview",15,WHITE,true));gap(info,7);
        info.addView(txt("Rankings and friend comparisons will be powered by the backend later.",12,MUTED,false));
    }
    private void profilePage(){
        LinearLayout p=card(content);p.setGravity(Gravity.CENTER);TextView avatar=txt(initials(),28,WHITE,true);
        avatar.setGravity(Gravity.CENTER);avatar.setBackground(shape(PURPLE,50));p.addView(avatar,lp(78,78));gap(p,12);
        p.addView(txt(name,20,WHITE,true));gap(p,5);p.addView(txt("Level 01 • Newcomer",12,MUTED,false));
        Button edit=button("Edit profile",true);edit.setOnClickListener(v->editName());content.addView(edit,lp(-1,48));
        profileOption("♛","My Achievements","Your completed milestones",()->info("My Achievements","Your achievements will be displayed here."));
        profileOption("▣","Token Wallet","VYBE token balance",()->info("Token Wallet","Your token wallet will be connected to the backend."));
        profileOption("⚙","Settings","App preferences",()->info("Settings","Settings will be available here."));
        profileOption("?","Help and Support","Get help with VYBE",()->info("Help and Support","Support information will be added soon."));
        Button logout=button("Log out",false);logout.setTextColor(Color.rgb(255,105,105));
        logout.setOnClickListener(v->new AlertDialog.Builder(this).setTitle("Log out?")
            .setMessage("Return to the welcome screen?").setNegativeButton("Cancel",null)
            .setPositiveButton("Log out",(a,b)->{auth="Welcome";selected="Home";render();}).show());
        content.addView(logout,lp(-1,48));
    }
    private void profileOption(String icon,String title,String desc,Runnable action){
        LinearLayout c=card(content);c.setOnClickListener(v->action.run());LinearLayout r=row();
        r.addView(txt(icon,23,PURPLE,true));LinearLayout labels=col();labels.setPadding(d(13),0,0,0);
        labels.addView(txt(title,14,WHITE,true));gap(labels,3);labels.addView(txt(desc,11,MUTED,false));
        r.addView(labels,new LinearLayout.LayoutParams(0,-2,1));r.addView(txt("›",25,MUTED,true));c.addView(r);
    }
    private void editName(){
        EditText input=new EditText(this);input.setSingleLine(true);input.setText(name);input.setPadding(d(16),d(12),d(16),d(12));
        new AlertDialog.Builder(this).setTitle("Edit your name").setView(input).setNegativeButton("Cancel",null)
            .setPositiveButton("Save",(a,b)->{String s=input.getText().toString().trim();if(!s.isEmpty())name=s;render();}).show();
    }
    private String initials(){return name.isEmpty()?"V":name.substring(0,1).toUpperCase();}
    private void info(String title,String message){new AlertDialog.Builder(this).setTitle(title).setMessage(message).setPositiveButton("Got it",null).show();}
    private void toast(String s){Toast.makeText(this,s,Toast.LENGTH_SHORT).show();}
    private void buildWelcome(){
        root.setPadding(d(24),d(35),d(24),d(24));TextView logo=txt("ϟ  TwinnyWins",25,WHITE,true);root.addView(logo);
        LinearLayout hero=col();hero.setGravity(Gravity.CENTER);root.addView(hero,new LinearLayout.LayoutParams(-1,0,1));
        TextView mark=txt("ϟ",76,PURPLE,true);mark.setGravity(Gravity.CENTER);mark.setBackground(shape(Color.rgb(40,27,63),34));
        hero.addView(mark,lp(140,140));gap(hero,35);TextView title=txt("Small wins.\nBig momentum.",34,WHITE,true);title.setGravity(Gravity.CENTER);hero.addView(title);
        gap(hero,14);TextView desc=txt("Build better habits, take on challenges,\nand win together with your friends.",14,MUTED,false);desc.setGravity(Gravity.CENTER);hero.addView(desc);
        Button start=button("Get started",true);start.setOnClickListener(v->{auth="Sign up";render();});root.addView(start,lp(-1,54));
        Button login=button("I already have an account",false);login.setOnClickListener(v->{auth="Log in";render();});
        LinearLayout.LayoutParams l=lp(-1,52);l.topMargin=d(12);root.addView(login,l);
    }
    private void buildAuth(){
        root.setPadding(d(24),d(22),d(24),d(25));Button back=button("‹  Back",false);back.setOnClickListener(v->{auth="Welcome";render();});root.addView(back,lp(100,42));
        gap(root,25);root.addView(txt("ϟ  TwinnyWins",23,WHITE,true));gap(root,35);
        root.addView(txt(auth.equals("Sign up")?"Create your account":"Welcome back!",29,WHITE,true));gap(root,7);
        root.addView(txt(auth.equals("Sign up")?"Start turning small steps into big wins.":"Your next win is waiting for you.",13,MUTED,false));gap(root,28);
        EditText user=null;
        if(auth.equals("Sign up")){root.addView(txt("Your name",13,WHITE,true));user=field("Enter your name");root.addView(user,lp(-1,52));gap(root,15);}
        root.addView(txt("Email address",13,WHITE,true));EditText email=field("Enter your email");root.addView(email,lp(-1,52));gap(root,15);
        root.addView(txt("Password",13,WHITE,true));EditText password=field("Enter your password");password.setInputType(129);root.addView(password,lp(-1,52));gap(root,22);
        final EditText nameField=user;
        Button submit=button(auth.equals("Sign up")?"Create account":"Log in",true);root.addView(submit,lp(-1,54));
        submit.setOnClickListener(v->{if(email.getText().toString().trim().isEmpty()||password.getText().length()<6||
                (nameField!=null&&nameField.getText().toString().trim().isEmpty())){toast("Enter your details. Password must be at least 6 characters.");return;}
            if(nameField!=null)name=nameField.getText().toString().trim();auth="App";selected="Home";toast("Preview mode: backend connection is pending.");render();});
        gap(root,18);TextView switcher=txt(auth.equals("Sign up")?"Already have an account?  Log in":"Don't have an account?  Sign up",13,PURPLE,true);
        switcher.setGravity(Gravity.CENTER);switcher.setOnClickListener(v->{auth=auth.equals("Sign up")?"Log in":"Sign up";render();});root.addView(switcher);
        gap(root,20);TextView note=txt("Authentication will be connected to Supabase later.",12,MUTED,false);root.addView(note);
    }
    private EditText field(String hint){
        EditText e=new EditText(this);e.setSingleLine(true);e.setTextColor(WHITE);e.setHintTextColor(MUTED);e.setHint(hint);
        e.setTextSize(14);e.setPadding(d(15),0,d(15),0);e.setBackground(outline(CARD,14));return e;
    }
}