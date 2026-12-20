# 00_survival functions.R
# version [0.1.1] 2026-12-19 Scott Akenhead

Habitat_linear_survival = function (observed, threshold, lethal){
    # 1. description.
    #   Assume no loss from a habitat variable until
    #   a *threshold* value (low or high) after which there is a linear decline in
    #   survival until zero after exceeding a *lethal* value.
    #   A fast but simplistic replacement for sigmoid/logistic
    #   Direction of effect: low flow is lethal _versus_ high temperature is lethal;
    #   determined by sign of (lethal - threshold).
    #   Cumulative effects must be cumulative survivals:
    #     1-(0.3*0.3)    = 0.91 = wrong
    #    (1-0.3)*(1-0.3) = 0.49 = right
    # 2. parameters. none.
    # 3. input. function arguments.
    # 4. code.
    effect = (observed - threshold)/(lethal - threshold)
    if (effect >= 1) return(0)
    if (effect <= 0) return(1)
    # 5. output.
    #   The result is survival which is 1-effect size, not effect.
    #   Survival is 0 to 1.
    #   *Warning:* zero survival past "lethal" might be unrealistic.
    return(1-effect)
}

Verhulst_survival = function(observed, threshold, lethal) {
    # 1. description
    #   logistic (aka sigmoid) model for habitat effect:
    #   [Wikipedia](https://en.wikipedia.org/wiki/Logistic_function)
    #   logistic equation:  1/ (1+exp(-slope*(x-center)))
    #   To utilize the arguments of Habitat_linear_survival(), use
    #   centre = (threshold + lethal) /2, location of 50% effect.
    #   slope=  4.4/(lethal-threshold); wider is less slope.
    #   from threshold as 10% effect and lethal as 90%.
    #   x=c(-2.2, 2.2); sigmoid(x,slope=1,center=0) =
    #       0.09975049 0.90024951 %>% round(3) = 0.100, 0.900
    #   positive slope: low effect at low values, high at high.
    #   negative slope,inverse logistic: high effect at low values.
    # 2. parameters. none.
    # 3. input. function arguments.
    # 4. code.
    center = (threshold + lethal) / 2
    slope = 4.4 / (lethal- threshold)
    effect = 1/(1+exp(-slope*(observed-center)))
    # 5. output. Survival from effect, range 0 to 1.
    return(1-effect)
}

Beverton_Holt = function(n,r,k) {
  a =(r*n)/(1+(r/k)*n)
  return(a)
}

