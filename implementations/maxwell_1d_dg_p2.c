
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
} maxwell_1d_coordinates;

typedef struct {
  double Ex;
  double Ey;
  double Ez;
  double Bx;
  double By;
  double Bz;
} maxwell_1d_state;

static inline bool
maxwell_1d_state_valid(const maxwell_1d_state *U)
{
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  
  return true;
}

typedef struct {
  double c;
} maxwell_1d_parameters;

static inline bool
maxwell_1d_parameters_valid(const maxwell_1d_parameters *P)
{
  double c = P->c;

  return (c > 0.0);
}

typedef struct {
  double flux_Ex;
  double flux_Ey;
  double flux_Ez;
  double flux_Bx;
  double flux_By;
  double flux_Bz;
} maxwell_1d_flux;

typedef struct {
  void (*x_flux)(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
    const maxwell_1d_state *U, maxwell_1d_flux *flux);
} maxwell_1d_fluxes_1D;

static inline void
maxwell_1d_x_flux(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
  const maxwell_1d_state *U, maxwell_1d_flux *flux)
{
  double x = C->x;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  double expr1 = (c * c);

  flux->flux_Ex = 0.0;
  flux->flux_Ey = (expr1 * Bz);
  flux->flux_Ez = -((expr1 * By));
  flux->flux_Bx = 0.0;
  flux->flux_By = -(Ez);
  flux->flux_Bz = Ey;
}

static inline maxwell_1d_fluxes_1D
create_fluxes()
{
  maxwell_1d_fluxes_1D fluxes;

  fluxes.x_flux = maxwell_1d_x_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
} maxwell_1d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
    const maxwell_1d_state *U, maxwell_1d_wavespeed *wavespeed);
} maxwell_1d_wavespeed_estimate_1D;

static inline void
maxwell_1d_x_wavespeed(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
  const maxwell_1d_state *U, maxwell_1d_wavespeed *wavespeed)
{
  double x = C->x;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  double expr1 = -(c);

  wavespeed->mu1 = expr1;
  wavespeed->mu2 = expr1;
  wavespeed->mu3 = c;
  wavespeed->mu4 = c;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
}

static inline maxwell_1d_wavespeed_estimate_1D
create_wavespeeds()
{
  maxwell_1d_wavespeed_estimate_1D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = maxwell_1d_x_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double Ex_x;
  double Ey_x;
  double Ez_x;
  double Bx_x;
  double By_x;
  double Bz_x;
} maxwell_1d_gradient;

typedef struct {
  double diffusive_flux_Ex;
  double diffusive_flux_Ey;
  double diffusive_flux_Ez;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
} maxwell_1d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
    const maxwell_1d_state *U, maxwell_1d_gradient *DU, maxwell_1d_diffusive_flux *flux);
} maxwell_1d_diffusive_fluxes_1D;

static inline void
maxwell_1d_x_diffusive_flux(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
  const maxwell_1d_state *U, maxwell_1d_gradient *DU, maxwell_1d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double Ez_x = DU->Ez_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;



  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
}

static inline maxwell_1d_diffusive_fluxes_1D
create_diffusive_fluxes()
{
  maxwell_1d_diffusive_fluxes_1D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = maxwell_1d_x_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_Ex;
  double source_Ey;
  double source_Ez;
  double source_Bx;
  double source_By;
  double source_Bz;
} maxwell_1d_source;

static inline void
maxwell_1d_source_term(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
  const maxwell_1d_state *U, maxwell_1d_source *source)
{
  double x = C->x;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;


  source->source_Ex = 0.0;
  source->source_Ey = 0.0;
  source->source_Ez = 0.0;
  source->source_Bx = 0.0;
  source->source_By = 0.0;
  source->source_Bz = 0.0;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
} maxwell_1d_source_speed;

static inline void
maxwell_1d_source_speed_estimate(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
  const maxwell_1d_state *U, maxwell_1d_source_speed *source_speed)
{
  double x = C->x;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
  source_speed->mu3 = 0.0;
  source_speed->mu4 = 0.0;
  source_speed->mu5 = 0.0;
  source_speed->mu6 = 0.0;
}

typedef struct {
  double wave_Ex;
  double wave_Ey;
  double wave_Ez;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
} maxwell_1d_hll_wave;

typedef struct {
  maxwell_1d_hll_wave wave1;
  maxwell_1d_hll_wave wave2;
} maxwell_1d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
    const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
    const maxwell_1d_parameters *P, maxwell_1d_hll_wave_family *wave_family);
} maxwell_1d_hll_waves_1D;

static inline void
maxwell_1d_hll_x_wave_family(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
  const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
  const maxwell_1d_parameters *P, maxwell_1d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double c = P->c;

  double expr1 = (Ex_R - Ex_L);
  double expr2 = (0.5 * expr1);
  double expr3 = fabs(c);
  double expr4 = -(expr3);
  double expr5 = (expr4 + expr3);
  double expr6 = (0.0 - 0.0);
  double expr7 = (expr3 - expr4);
  double expr8 = (((0.5 * (expr5 * expr1)) - expr6) / expr7);
  double expr9 = (Ey_R - Ey_L);
  double expr10 = (0.5 * expr9);
  double expr11 = (c * c);
  double expr12 = (((0.5 * (expr5 * expr9)) - ((expr11 * Bz_R) - (expr11 * Bz_L))) / expr7);
  double expr13 = (Ez_R - Ez_L);
  double expr14 = (0.5 * expr13);
  double expr15 = (((0.5 * (expr5 * expr13)) - (-((expr11 * By_R)) - -((expr11 * By_L)))) / expr7);
  double expr16 = (Bx_R - Bx_L);
  double expr17 = (0.5 * expr16);
  double expr18 = (((0.5 * (expr5 * expr16)) - expr6) / expr7);
  double expr19 = (By_R - By_L);
  double expr20 = (0.5 * expr19);
  double expr21 = (((0.5 * (expr5 * expr19)) - (-(Ez_R) - -(Ez_L))) / expr7);
  double expr22 = (Bz_R - Bz_L);
  double expr23 = (0.5 * expr22);
  double expr24 = (((0.5 * (expr5 * expr22)) - expr9) / expr7);

  wave_family->wave1.wave_Ex = (expr2 + expr8);
  wave_family->wave1.wave_Ey = (expr10 + expr12);
  wave_family->wave1.wave_Ez = (expr14 + expr15);
  wave_family->wave1.wave_Bx = (expr17 + expr18);
  wave_family->wave1.wave_By = (expr20 + expr21);
  wave_family->wave1.wave_Bz = (expr23 + expr24);

  wave_family->wave2.wave_Ex = (expr2 - expr8);
  wave_family->wave2.wave_Ey = (expr10 - expr12);
  wave_family->wave2.wave_Ez = (expr14 - expr15);
  wave_family->wave2.wave_Bx = (expr17 - expr18);
  wave_family->wave2.wave_By = (expr20 - expr21);
  wave_family->wave2.wave_Bz = (expr23 - expr24);
}

static inline maxwell_1d_hll_waves_1D
create_waves()
{
  maxwell_1d_hll_waves_1D waves;

  waves.x_wave_family = maxwell_1d_hll_x_wave_family;
  
  return waves;
}

static inline bool
maxwell_1d_hll_x_waves_consistent(const maxwell_1d_coordinates *C, const maxwell_1d_state *U,
  const maxwell_1d_parameters *P)
{
  maxwell_1d_hll_wave_family wave_family;
  maxwell_1d_hll_x_wave_family(C, C, U, U, P, &wave_family);

  double Ex_wave1 = wave_family.wave1.wave_Ex;
  double Ex_wave2 = wave_family.wave2.wave_Ex;
  double Ey_wave1 = wave_family.wave1.wave_Ey;
  double Ey_wave2 = wave_family.wave2.wave_Ey;
  double Ez_wave1 = wave_family.wave1.wave_Ez;
  double Ez_wave2 = wave_family.wave2.wave_Ez;
  double Bx_wave1 = wave_family.wave1.wave_Bx;
  double Bx_wave2 = wave_family.wave2.wave_Bx;
  double By_wave1 = wave_family.wave1.wave_By;
  double By_wave2 = wave_family.wave2.wave_By;
  double Bz_wave1 = wave_family.wave1.wave_Bz;
  double Bz_wave2 = wave_family.wave2.wave_Bz;

  return ((fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8) &&
    (fabs(Ez_wave1) < 1.0e-8) && (fabs(Ez_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8));
}

static inline bool
maxwell_1d_hll_x_waves_valid(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
  const maxwell_1d_state *U_L, const maxwell_1d_state *U_R, const maxwell_1d_parameters *P)
{
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;

  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;
  double Ez_jump = Ez_R - Ez_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;

  maxwell_1d_hll_wave_family wave_family;
  maxwell_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;
  double Ez_wave_sum = wave_family.wave1.wave_Ez + wave_family.wave2.wave_Ez;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;

  return (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum) < 1.0e-8) && (fabs(Ez_jump -
    Ez_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) && (fabs(By_jump - By_wave_sum) < 1.0e-8) &&
    (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} maxwell_1d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
    const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
    const maxwell_1d_parameters *P, maxwell_1d_hll_speed_family *speed_family);
} maxwell_1d_hll_speeds_1D;

static inline void
maxwell_1d_hll_x_speed_family(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
  const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
  const maxwell_1d_parameters *P, maxwell_1d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double Ex_L = U_L->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double c = P->c;

  double expr1 = fabs(c);

  speed_family->speed1 = -(expr1);
  speed_family->speed2 = expr1;
}

static inline maxwell_1d_hll_speeds_1D
create_speeds()
{
  maxwell_1d_hll_speeds_1D speeds;

  speeds.x_speed_family = maxwell_1d_hll_x_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_Ex;
  double fluctuation_Ey;
  double fluctuation_Ez;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
} maxwell_1d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
    const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
    const maxwell_1d_parameters *P, maxwell_1d_hll_fluctuation *fluctuation);
} maxwell_1d_hll_fluctuations_1D;

static inline void
maxwell_1d_hll_x_left_fluctuation(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
  const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
  const maxwell_1d_parameters *P, maxwell_1d_hll_fluctuation *left_fluctuation)
{
  maxwell_1d_hll_wave_family wave_family;
  maxwell_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_1d_hll_speed_family speed_family;
  maxwell_1d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Ez = 
    (wave_family.wave1.wave_Ez * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ez * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmin(speed_family.speed2, 0.0));
}

static inline void
maxwell_1d_hll_x_right_fluctuation(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
  const maxwell_1d_state *U_L, const maxwell_1d_state *U_R,
  const maxwell_1d_parameters *P, maxwell_1d_hll_fluctuation *right_fluctuation)
{
  maxwell_1d_hll_wave_family wave_family;
  maxwell_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_1d_hll_speed_family speed_family;
  maxwell_1d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_Ex = 
    (wave_family.wave1.wave_Ex * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ex * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ey = 
    (wave_family.wave1.wave_Ey * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ey * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Ez = 
    (wave_family.wave1.wave_Ez * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Ez * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmax(speed_family.speed2, 0.0));
}

static inline maxwell_1d_hll_fluctuations_1D
create_left_fluctuations()
{
  maxwell_1d_hll_fluctuations_1D left_fluctuations;

  left_fluctuations.x_fluctuation = maxwell_1d_hll_x_left_fluctuation;

  return left_fluctuations;
}

static inline maxwell_1d_hll_fluctuations_1D
create_right_fluctuations()
{
  maxwell_1d_hll_fluctuations_1D right_fluctuations;

  right_fluctuations.x_fluctuation = maxwell_1d_hll_x_right_fluctuation;

  return right_fluctuations;
}

static inline bool
maxwell_1d_hll_x_left_fluctuations_consistent(const maxwell_1d_coordinates *C, const maxwell_1d_state *U,
  const maxwell_1d_parameters *P)
{
  maxwell_1d_hll_fluctuation left_fluctuation;
  maxwell_1d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;
  double Ez_left_fluctuation = left_fluctuation.fluctuation_Ez;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;

  return ((fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) < 1.0e-8) && (fabs(Ez_left_fluctuation) <
    1.0e-8) && (fabs(Bx_left_fluctuation) < 1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) &&
    (fabs(Bz_left_fluctuation) < 1.0e-8));
}

static inline bool
maxwell_1d_hll_x_right_fluctuations_consistent(const maxwell_1d_coordinates *C, const maxwell_1d_state *U,
  const maxwell_1d_parameters *P)
{
  maxwell_1d_hll_fluctuation right_fluctuation;
  maxwell_1d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;
  double Ez_right_fluctuation = right_fluctuation.fluctuation_Ez;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;

  return ((fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) < 1.0e-8) && (fabs(Ez_right_fluctuation)
    < 1.0e-8) && (fabs(Bx_right_fluctuation) < 1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) &&
    (fabs(Bz_right_fluctuation) < 1.0e-8));
}

static inline bool
maxwell_1d_hll_x_fluctuations_valid(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C_R,
  const maxwell_1d_state *U_L, const maxwell_1d_state *U_R, const maxwell_1d_parameters *P)
{
  maxwell_1d_flux left_flux;
  maxwell_1d_x_flux(C_L, P, U_L, &left_flux);

  maxwell_1d_flux right_flux;
  maxwell_1d_x_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;

  maxwell_1d_hll_fluctuation left_fluctuation;
  maxwell_1d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  maxwell_1d_hll_fluctuation right_fluctuation;
  maxwell_1d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;
  double Ez_fluctuation_sum = left_fluctuation.fluctuation_Ez + right_fluctuation.fluctuation_Ez;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;

  return (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) && (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ez_flux_jump - Ez_fluctuation_sum) < 1.0e-8) && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) &&
    (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) && (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_Ex_0;
  double dg_state_Ex_1;
  double dg_state_Ex_2;
  double dg_state_Ey_0;
  double dg_state_Ey_1;
  double dg_state_Ey_2;
  double dg_state_Ez_0;
  double dg_state_Ez_1;
  double dg_state_Ez_2;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
} maxwell_1d_p2_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} maxwell_1d_p2_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, maxwell_1d_p2_modal_dg_basis *basis);
} maxwell_1d_p2_modal_dg_basis_1D;

static inline void
maxwell_1d_p2_modal_dg_x_basis(const double xi, maxwell_1d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline maxwell_1d_p2_modal_dg_basis_1D
create_basis()
{
  maxwell_1d_p2_modal_dg_basis_1D basis;

  basis.x_basis = maxwell_1d_p2_modal_dg_x_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_Ex;
  double dg_reconstruction_Ey;
  double dg_reconstruction_Ez;
  double dg_reconstruction_Bx;
  double dg_reconstruction_By;
  double dg_reconstruction_Bz;
} maxwell_1d_p2_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
    const maxwell_1d_p2_modal_dg_state *dg_state, maxwell_1d_p2_modal_dg_reconstruction *dg_reconstruction);
} maxwell_1d_p2_modal_dg_reconstruction_1D;

static inline void
maxwell_1d_p2_modal_dg_x_left_reconstruction(const double xi, const maxwell_1d_coordinates *C,
  const maxwell_1d_parameters *P, const maxwell_1d_p2_modal_dg_state *dg_state,
  maxwell_1d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;

  left_reconstruction->dg_reconstruction_Ex = ((Ex_0 - Ex_1) + Ex_2);
  left_reconstruction->dg_reconstruction_Ey = ((Ey_0 - Ey_1) + Ey_2);
  left_reconstruction->dg_reconstruction_Ez = ((Ez_0 - Ez_1) + Ez_2);
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_1) + Bx_2);
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_1) + By_2);
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_1) + Bz_2);
}

static inline void
maxwell_1d_p2_modal_dg_x_right_reconstruction(const double xi, const maxwell_1d_coordinates *C,
  const maxwell_1d_parameters *P, const maxwell_1d_p2_modal_dg_state *dg_state,
  maxwell_1d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;

  right_reconstruction->dg_reconstruction_Ex = ((Ex_0 + Ex_1) + Ex_2);
  right_reconstruction->dg_reconstruction_Ey = ((Ey_0 + Ey_1) + Ey_2);
  right_reconstruction->dg_reconstruction_Ez = ((Ez_0 + Ez_1) + Ez_2);
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_1) + Bx_2);
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_1) + By_2);
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_1) + Bz_2);
}

static inline maxwell_1d_p2_modal_dg_reconstruction_1D
create_left_reconstruction()
{
  maxwell_1d_p2_modal_dg_reconstruction_1D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = maxwell_1d_p2_modal_dg_x_left_reconstruction;

  return left_reconstruction;
}

static inline maxwell_1d_p2_modal_dg_reconstruction_1D
create_right_reconstruction()
{
  maxwell_1d_p2_modal_dg_reconstruction_1D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = maxwell_1d_p2_modal_dg_x_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_Ex_0;
  double dg_volume_integral_Ex_1;
  double dg_volume_integral_Ex_2;
  double dg_volume_integral_Ey_0;
  double dg_volume_integral_Ey_1;
  double dg_volume_integral_Ey_2;
  double dg_volume_integral_Ez_0;
  double dg_volume_integral_Ez_1;
  double dg_volume_integral_Ez_2;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
} maxwell_1d_p2_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
    const maxwell_1d_p2_modal_dg_state *dg_state, maxwell_1d_p2_modal_dg_volume_integral *volume_integral);
} maxwell_1d_p2_modal_dg_volume_integrals_1D;

static inline void
maxwell_1d_p2_modal_dg_x_volume_integral(const maxwell_1d_coordinates *C, const maxwell_1d_parameters *P,
  const maxwell_1d_p2_modal_dg_state *dg_state, maxwell_1d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double expr1 = (5.0 / 9.0);
  double expr2 = (expr1 * 0.0);
  double expr3 = (8.0 / 9.0);
  double expr4 = ((expr2 + (expr3 * 0.0)) + expr2);
  double expr5 = (c * c);
  double expr6 = sqrt((3.0 / 5.0));
  double expr7 = (expr6 * Bz_1);
  double expr8 = (0.4 * Bz_2);
  double expr9 = (expr5 * ((Bz_0 - expr7) + expr8));
  double expr10 = (expr5 * ((Bz_0 + expr7) + expr8));
  double expr11 = (expr6 * By_1);
  double expr12 = (0.4 * By_2);
  double expr13 = -((expr5 * ((By_0 - expr11) + expr12)));
  double expr14 = -((expr5 * ((By_0 + expr11) + expr12)));
  double expr15 = (expr6 * Ez_1);
  double expr16 = (0.4 * Ez_2);
  double expr17 = -(((Ez_0 - expr15) + expr16));
  double expr18 = -(((Ez_0 + expr15) + expr16));
  double expr19 = (expr6 * Ey_1);
  double expr20 = (0.4 * Ey_2);
  double expr21 = ((Ey_0 - expr19) + expr20);
  double expr22 = ((Ey_0 + expr19) + expr20);
  double expr23 = ((5.0 / 3.0) * expr6);
  double expr24 = (expr23 * (0.0 - 0.0));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = expr4;
  volume_integral->dg_volume_integral_Ex_2 = expr24;

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = (((expr1 * expr9) + (expr3 * (expr5 * (Bz_0 - (0.5 * Bz_2))))) + (expr1 *
    expr10));
  volume_integral->dg_volume_integral_Ey_2 = (expr23 * (expr10 - expr9));

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = (((expr1 * expr13) + (expr3 * -((expr5 * (By_0 - (0.5 * By_2)))))) + (expr1
    * expr14));
  volume_integral->dg_volume_integral_Ez_2 = (expr23 * (expr14 - expr13));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr4;
  volume_integral->dg_volume_integral_Bx_2 = expr24;

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = (((expr1 * expr17) + (expr3 * -((Ez_0 - (0.5 * Ez_2))))) + (expr1 *
    expr18));
  volume_integral->dg_volume_integral_By_2 = (expr23 * (expr18 - expr17));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = (((expr1 * expr21) + (expr3 * (Ey_0 - (0.5 * Ey_2)))) + (expr1 * expr22));
  volume_integral->dg_volume_integral_Bz_2 = (expr23 * (expr22 - expr21));
}

static inline maxwell_1d_p2_modal_dg_volume_integrals_1D
create_volume_integrals()
{
  maxwell_1d_p2_modal_dg_volume_integrals_1D volume_integrals;

  volume_integrals.x_volume_integral = maxwell_1d_p2_modal_dg_x_volume_integral;

  return volume_integrals;
}

static inline void
maxwell_1d_p2_modal_dg_evaluate_reference(const double xi, const maxwell_1d_p2_modal_dg_state *dg_state,
    maxwell_1d_state *U_eval)
{
  maxwell_1d_p2_modal_dg_basis x_basis;
  maxwell_1d_p2_modal_dg_x_basis(xi, &x_basis);

  U_eval->Ex = 
    (dg_state->dg_state_Ex_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_2 * x_basis.dg_basis_2);

  U_eval->Ey = 
    (dg_state->dg_state_Ey_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Ey_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Ey_2 * x_basis.dg_basis_2);

  U_eval->Ez = 
    (dg_state->dg_state_Ez_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Ez_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Ez_2 * x_basis.dg_basis_2);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_2);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_2);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_2);
}

static inline void
maxwell_1d_p2_modal_dg_evaluate(const maxwell_1d_coordinates *C_L, const maxwell_1d_coordinates *C,
  const maxwell_1d_coordinates *C_R, const maxwell_1d_p2_modal_dg_state *dg_state,
  maxwell_1d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);

  maxwell_1d_p2_modal_dg_evaluate_reference(xi, dg_state, U_eval);
}

typedef struct {
  double stage_Ex;
  double stage_Ey;
  double stage_Ez;
  double stage_Bx;
  double stage_By;
  double stage_Bz;
} maxwell_1d_ssp_rk3_stage;

typedef struct {
  maxwell_1d_ssp_rk3_stage stage1;
  maxwell_1d_ssp_rk3_stage stage2;
  maxwell_1d_ssp_rk3_stage stage3;
} maxwell_1d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const maxwell_1d_coordinates *C0, const maxwell_1d_coordinates *C1,
    const maxwell_1d_coordinates *C2, const maxwell_1d_state *U0, const maxwell_1d_state *U1,
    const maxwell_1d_state *U2, const maxwell_1d_state *U0_RHS, const maxwell_1d_state *U1_RHS,
    const maxwell_1d_state *U2_RHS, const maxwell_1d_parameters *P, const double dt,
    maxwell_1d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const maxwell_1d_coordinates *C0, const maxwell_1d_coordinates *C1,
    const maxwell_1d_coordinates *C2, const maxwell_1d_state *U0, const maxwell_1d_state *U1,
    const maxwell_1d_state *U2, const maxwell_1d_state *U0_RHS, const maxwell_1d_state *U1_RHS,
    const maxwell_1d_state *U2_RHS, const maxwell_1d_parameters *P, const double dt,
    maxwell_1d_ssp_rk3_stage_family *stage_family);
} maxwell_1d_ssp_rk3_stages_1D;

static inline void
maxwell_1d_ssp_rk3_x_stage_family(const maxwell_1d_coordinates *C0, const maxwell_1d_coordinates *C1,
  const maxwell_1d_coordinates *C2, const maxwell_1d_state *U0, const maxwell_1d_state *U1,
  const maxwell_1d_state *U2, const maxwell_1d_state *U0_RHS, const maxwell_1d_state *U1_RHS,
  const maxwell_1d_state *U2_RHS, const maxwell_1d_parameters *P, const double dt,
  maxwell_1d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double Ez0 = U0->Ez;
  double Ez1 = U1->Ez;
  double Ez2 = U2->Ez;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double Ez0_rhs = U0_RHS->Ez;
  double Ez1_rhs = U1_RHS->Ez;
  double Ez2_rhs = U2_RHS->Ez;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double c = P->c;

  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));
  stage_family->stage1.stage_Ez = (Ez0 + (dt * Ez0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));

  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));
  stage_family->stage2.stage_Ez = ((0.75 * Ez0) + (0.25 * (Ez1 + (dt * Ez1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));

  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
  stage_family->stage3.stage_Ez = (((1.0 / 3.0) * Ez0) + ((2.0 / 3.0) * (Ez2 + (dt * Ez2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
}

static inline void
maxwell_1d_ssp_rk3_source_stage_family(const maxwell_1d_coordinates *C0, const maxwell_1d_coordinates *C1,
  const maxwell_1d_coordinates *C2, const maxwell_1d_state *U0, const maxwell_1d_state *U1,
  const maxwell_1d_state *U2, const maxwell_1d_state *U0_RHS, const maxwell_1d_state *U1_RHS,
  const maxwell_1d_state *U2_RHS, const maxwell_1d_parameters *P, const double dt,
  maxwell_1d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double Ex0 = U0->Ex;
  double Ex1 = U1->Ex;
  double Ex2 = U2->Ex;
  double Ey0 = U0->Ey;
  double Ey1 = U1->Ey;
  double Ey2 = U2->Ey;
  double Ez0 = U0->Ez;
  double Ez1 = U1->Ez;
  double Ez2 = U2->Ez;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double Ex0_rhs = U0_RHS->Ex;
  double Ex1_rhs = U1_RHS->Ex;
  double Ex2_rhs = U2_RHS->Ex;
  double Ey0_rhs = U0_RHS->Ey;
  double Ey1_rhs = U1_RHS->Ey;
  double Ey2_rhs = U2_RHS->Ey;
  double Ez0_rhs = U0_RHS->Ez;
  double Ez1_rhs = U1_RHS->Ez;
  double Ez2_rhs = U2_RHS->Ez;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double c = P->c;

  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));
  stage_family->stage1.stage_Ez = (Ez0 + (dt * Ez0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));

  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));
  stage_family->stage2.stage_Ez = ((0.75 * Ez0) + (0.25 * (Ez1 + (dt * Ez1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));

  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
  stage_family->stage3.stage_Ez = (((1.0 / 3.0) * Ez0) + ((2.0 / 3.0) * (Ez2 + (dt * Ez2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
}

static inline maxwell_1d_ssp_rk3_stages_1D
create_stages()
{
  maxwell_1d_ssp_rk3_stages_1D stages;

  stages.x_stage_family = maxwell_1d_ssp_rk3_x_stage_family;
  stages.source_stage_family = maxwell_1d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
maxwell_1d_ssp_rk3_x_stages_consistent(const maxwell_1d_coordinates *C, const maxwell_1d_state *U,
  const maxwell_1d_state *U_RHS, const maxwell_1d_parameters *P)
{
  maxwell_1d_ssp_rk3_stage_family stage_family;
  maxwell_1d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;
  double Ez_stage1 = stage_family.stage1.stage_Ez;
  double Ez_stage2 = stage_family.stage2.stage_Ez;
  double Ez_stage3 = stage_family.stage3.stage_Ez;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;

  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  return ((fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8) &&
    (fabs(Ez_stage1 - Ez) < 1.0e-8) && (fabs(Ez_stage2 - Ez) < 1.0e-8) && (fabs(Ez_stage3 - Ez) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8));
}

static inline bool
maxwell_1d_ssp_rk3_source_stages_consistent(const maxwell_1d_coordinates *C, const maxwell_1d_state *U,
  const maxwell_1d_state *U_RHS, const maxwell_1d_parameters *P)
{
  maxwell_1d_ssp_rk3_stage_family stage_family;
  maxwell_1d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double Ex_stage1 = stage_family.stage1.stage_Ex;
  double Ex_stage2 = stage_family.stage2.stage_Ex;
  double Ex_stage3 = stage_family.stage3.stage_Ex;
  double Ey_stage1 = stage_family.stage1.stage_Ey;
  double Ey_stage2 = stage_family.stage2.stage_Ey;
  double Ey_stage3 = stage_family.stage3.stage_Ey;
  double Ez_stage1 = stage_family.stage1.stage_Ez;
  double Ez_stage2 = stage_family.stage2.stage_Ez;
  double Ez_stage3 = stage_family.stage3.stage_Ez;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;

  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  return ((fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8) &&
    (fabs(Ez_stage1 - Ez) < 1.0e-8) && (fabs(Ez_stage2 - Ez) < 1.0e-8) && (fabs(Ez_stage3 - Ez) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    