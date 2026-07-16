****************************************************************;
*Author: POONAM KUNWAR                                          ;
*Collaborators:                                                 ;
*Program Purpose: (ST 13 Project 2)                             ;
*Date: April 25, 2026                                           ;
****************************************************************;

* Step 1: Create a permanent library ;

LIBNAME bikeproj '/home/u64430269/MyLib';

* Step 2: Import the CSV file ;
proc import datafile="/home/u64430269/day.csv"
    out=bikeproj.bike_raw
    dbms=csv
    replace;
    guessingrows=max;
    getnames=yes;
run;

* Step 3: Check structure of the dataset ;
proc contents data=bikeproj.bike_raw;
    title "Dataset Structure";
run;

* Step 4: Data preparation and variable creation ;
data bikeproj.bike_clean;
    set bikeproj.bike_raw;

    drop instant;

    * Total daily rentals;
    total_rentals = casual + registered;

    * Weekday vs weekend/holiday classification ;
    length day_type $20;

    if workingday = 1 then 
        day_type = "Weekday";
    else 
        day_type = "Weekend/Holiday";

    * Season labels ;
    length season_label $10;

    if season = 1 then 
        season_label = "Spring";
    else if season = 2 then 
        season_label = "Summer";
    else if season = 3 then 
        season_label = "Fall";
    else if season = 4 then 
        season_label = "Winter";

    * Weather labels ;
    length weather_label $30;

    if weathersit = 1 then 
        weather_label = "Clear";
    else if weathersit = 2 then 
        weather_label = "Mist/Cloudy";
    else if weathersit = 3 then 
        weather_label = "Light Rain/Snow";

    * Year label ;
    length year_label $6;

    if yr = 0 then 
        year_label = "2011";
    else if yr = 1 then 
        year_label = "2012";

    * Casual user percentage ;
    casual_pct = casual / total_rentals;

    * Humidity category for 3 variables EDA ;
    length hum_group $20;

    if hum < 0.45 then 
        hum_group = "Low Humidity";
    else if hum < 0.65 then 
        hum_group = "Medium Humidity";
    else 
        hum_group = "High Humidity";

    label total_rentals = "Total Daily Rentals"
          casual_pct    = "Casual User Percentage"
          temp          = "Normalized Temperature"
          hum           = "Normalized Humidity"
          windspeed     = "Normalized Windspeed";
run;


* Step 5: Data validation and missing value checks;

*Check structure of cleaned dataset;
proc contents data=bikeproj.bike_clean;
    title "Cleaned Dataset Structure";
run;

*Preview first 10 observations;
proc print data=bikeproj.bike_clean(obs=10);
    title "First 10 Observations of Cleaned Dataset";
run;

*Check missing values for numeric variables;
proc means data=bikeproj.bike_clean n nmiss;
    var _numeric_;
    title "Numeric Missing Value Check";
run;

*Check missing values for character variables;
proc freq data=bikeproj.bike_clean;
    tables _character_ / missing;
    title "Character Missing Value Check";
run;

*Verify total_rentals calculation;
data total_check;
    set bikeproj.bike_clean;

    if total_rentals ne casual + registered;
run;

proc print data=total_check;
    title "Rows with Incorrect Total Rental Calculation";
run;

**************************************************************;
*Exploratory Data Analysis                                   *;
**************************************************************;

*Create grouped variables for clearer EDA;
data bikeproj.bike_clean;
    set bikeproj.bike_clean;

    length temp_group $15 wind_group $15;

    /* Temperature groups */
    if temp < 0.35 then 
        temp_group = "Low Temp";
    else if temp < 0.60 then 
        temp_group = "Medium Temp";
    else 
        temp_group = "High Temp";

    /* Windspeed groups */
    if windspeed < 0.15 then 
        wind_group = "Low Wind";
    else if windspeed < 0.25 then 
        wind_group = "Medium Wind";
    else 
        wind_group = "High Wind";
run;


/*------------------------------------------------------------
Scenario 1: Distribution of total daily bike rentals
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    histogram total_rentals / fillattrs=(color=cx9ecae1);
    density total_rentals / lineattrs=(color=cx08519c thickness=2);
    title "Scenario 1: Distribution of Total Daily Bike Rentals";
    xaxis label="Total Daily Rentals";
    yaxis label="Frequency";
run;


/*------------------------------------------------------------
Scenario 2: Average total rentals by day type
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    styleattrs datacolors=(cx6baed6 cxfdae6b);
    vbar day_type / response=total_rentals stat=mean
                    group=day_type datalabel;
    title "Scenario 2: Average Total Rentals by Day Type";
    xaxis label="Day Type";
    yaxis label="Average Total Daily Rentals";
run;


/*------------------------------------------------------------
Scenario 3: Total rentals by season                           
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    styleattrs datacolors=(cxa1d99b cxfdd0a2 cxfc9272 cx9ecae1);
    vbox total_rentals / category=season_label group=season_label;
    title "Scenario 3: Total Daily Rentals by Season";
    xaxis label="Season";
    yaxis label="Total Daily Rentals";
run;


/*------------------------------------------------------------
Scenario 4: Average total rentals by weather condition
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    styleattrs datacolors=(cx9ecae1 cxbcbddc cxfcae91);
    vbar weather_label / response=total_rentals stat=mean
                         group=weather_label datalabel;
    title "Scenario 4: Average Total Rentals by Weather Condition";
    xaxis label="Weather Condition";
    yaxis label="Average Total Daily Rentals";
run;


/*------------------------------------------------------------
Scenario 5: Casual vs registered rentals by season
------------------------------------------------------------*/

* Convert casual and registered users into long format;
data user_type_long;
    set bikeproj.bike_clean;

    length user_type $12;

    user_type = "Casual";
    rentals = casual;
    output;

    user_type = "Registered";
    rentals = registered;
    output;
run;

proc sgplot data=user_type_long;
    styleattrs datacolors=(cxfdae6b cx6baed6);
    vbar season_label / response=rentals stat=mean
                        group=user_type groupdisplay=cluster datalabel;
    title "Scenario 5: Average Casual and Registered Rentals by Season";
    xaxis label="Season";
    yaxis label="Average Daily Rentals";
    keylegend / title="User Type";
run;


/*------------------------------------------------------------
Scenario 6: Average rentals by season and weather condition
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    styleattrs datacolors=(cx9ecae1 cxbcbddc cxfcae91);
    vbar season_label / response=total_rentals stat=mean
                        group=weather_label groupdisplay=cluster datalabel;
    title "Scenario 6: Average Total Rentals by Season and Weather Condition";
    xaxis label="Season";
    yaxis label="Average Total Daily Rentals";
    keylegend / title="Weather Condition";
run;


/*------------------------------------------------------------
Scenario 7: Average rentals by temperature group
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    styleattrs datacolors=(cxa1d99b cxfdd0a2 cxfc9272);
    vbar temp_group / response=total_rentals stat=mean
                      group=temp_group datalabel;
    title "Scenario 7: Average Total Rentals by Temperature Group";
    xaxis label="Temperature Group";
    yaxis label="Average Total Daily Rentals";
run;


/*------------------------------------------------------------
Scenario 8: Average rentals by humidity group
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    styleattrs datacolors=(cx9ecae1 cxfdd0a2 cxfc9272);
    vbar hum_group / response=total_rentals stat=mean
                     group=hum_group datalabel;
    title "Scenario 8: Average Total Rentals by Humidity Group";
    xaxis label="Humidity Group";
    yaxis label="Average Total Daily Rentals";
run;


/*------------------------------------------------------------
Scenario 9: Average daily rentals by month
------------------------------------------------------------*/

proc sgplot data=bikeproj.bike_clean;
    vline mnth / response=total_rentals stat=mean markers
        lineattrs=(color=cx2171b5 thickness=2)
        markerattrs=(symbol=circlefilled color=cx2171b5 size=8);
    title "Scenario 9: Average Daily Rentals by Month";
    xaxis label="Month";
    yaxis label="Average Total Daily Rentals";
run;


/*------------------------------------------------------------
Scenario 10: Overall proportion of casual and registered users
------------------------------------------------------------*/

* Create total casual and registered counts ;
proc means data=bikeproj.bike_clean noprint;
    var casual registered;
    output out=user_totals sum=total_casual total_registered;
run;

* Reshape totals for pie chart ;
data user_share;
    set user_totals;

    length user_type $12;

    user_type = "Casual";
    total_users = total_casual;
    output;

    user_type = "Registered";
    total_users = total_registered;
    output;

    keep user_type total_users;
run;

* Print user share table ;
proc print data=user_share;
    title "Scenario 10: Total Casual and Registered User Counts";
run;

* Pie chart ;
proc gchart data=user_share;
    pie user_type / sumvar=total_users
                    percent=inside
                    value=inside
                    slice=outside
                    coutline=black;
    title "Scenario 10: Proportion of Casual and Registered Users";
run;
quit;


/*------------------------------------------------------------
 Average rentals by season and weather condition
------------------------------------------------------------*/

proc tabulate data=bikeproj.bike_clean;
    class season_label weather_label;
    var total_rentals;
    table season_label,
          weather_label*total_rentals*(mean std n);
    title "Supporting Table: Average Rentals by Season and Weather Condition";
run;


ods graphics off;


*************************************************************;
*One-Way ANOVA Analysis                                     *;
*Test whether average total daily rentals differ by season. *;
*************************************************************;

* Summary statistics by season ;
proc means data=bikeproj.bike_clean n mean std min q1 median q3 max;
    class season_label;
    var total_rentals;
    title "Summary Statistics for Total Rentals by Season";
run;


* One-Way ANOVA: Total rentals by season ;
proc glm data=bikeproj.bike_clean plots=diagnostics;
    class season_label;
    model total_rentals = season_label;
    means season_label / tukey hovtest=levene;
    title "One-Way ANOVA: Total Daily Rentals by Season";
run;
quit;


* Save residuals and predicted values for ANOVA assumption checks ;
proc glm data=bikeproj.bike_clean;
    class season_label;
    model total_rentals = season_label;
    output out=anova_residuals r=residual p=predicted;
    title "ANOVA Model Output with Residuals";
run;
quit;


* Check normality of ANOVA residuals ;
proc univariate data=anova_residuals normal;
    var residual;
    histogram residual / normal;
    qqplot residual / normal(mu=est sigma=est);
    title "Normality Check for ANOVA Residuals";
run;


* Residual plot for ANOVA ;
proc sgplot data=anova_residuals;
    scatter x=predicted y=residual;
    refline 0 / axis=y lineattrs=(color=red thickness=2);
    title "Residuals vs Predicted Values for One-Way ANOVA";
    xaxis label="Predicted Total Rentals";
    yaxis label="Residuals";
run;



***************************************************************************************;
*GLM Analysis                                                                         *;
*Model total daily rentals using both categorical and continuous predictors.          *;
***************************************************************************************;

* Main GLM model;
proc glm data=bikeproj.bike_clean plots=diagnostics;
    class season_label weather_label;
    model total_rentals = season_label weather_label temp hum windspeed / solution;
    title "GLM Model: Predicting Total Daily Bike Rentals";
run;
quit;


* Save GLM residuals and predicted values ;
proc glm data=bikeproj.bike_clean;
    class season_label weather_label;
    model total_rentals = season_label weather_label temp hum windspeed / solution;
    output out=glm_residuals r=residual p=predicted;
    title "GLM Model Output with Residuals";
run;
quit;


* Check normality of GLM residuals ;
proc univariate data=glm_residuals normal;
    var residual;
    histogram residual / normal;
    qqplot residual / normal(mu=est sigma=est);
    title "Normality Check for GLM Residuals";
run;


* GLM residual plot ;
proc sgplot data=glm_residuals;
    scatter x=predicted y=residual;
    refline 0 / axis=y lineattrs=(color=red thickness=2);
    title "Residuals vs Predicted Values for GLM";
    xaxis label="Predicted Total Rentals";
    yaxis label="Residuals";
run;


* Optional: observed vs predicted rentals ;
proc sgplot data=glm_residuals;
    scatter x=predicted y=total_rentals;
    lineparm x=0 y=0 slope=1 / lineattrs=(color=red thickness=2);
    title "Observed vs Predicted Total Rentals from GLM";
    xaxis label="Predicted Total Rentals";
    yaxis label="Observed Total Rentals";
run;