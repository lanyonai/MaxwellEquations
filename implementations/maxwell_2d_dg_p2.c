
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} maxwell_2d_coordinates;

typedef struct {
  double Ex;
  double Ey;
  double Ez;
  double Bx;
  double By;
  double Bz;
} maxwell_2d_state;

static inline bool
maxwell_2d_state_valid(const maxwell_2d_state *U)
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
} maxwell_2d_parameters;

static inline bool
maxwell_2d_parameters_valid(const maxwell_2d_parameters *P)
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
} maxwell_2d_flux;

typedef struct {
  void (*x_flux)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_state *U, maxwell_2d_flux *flux);
  void (*y_flux)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_state *U, maxwell_2d_flux *flux);
} maxwell_2d_fluxes_2D;

static inline void
maxwell_2d_x_flux(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  double expr1 = (c * c);
  double expr2 = (expr1 * Bz);

  flux->flux_Ex = 0.0;
  flux->flux_Ey = expr2;
  flux->flux_Ez = -((expr1 * By));
  flux->flux_Bx = 0.0;
  flux->flux_By = -(Ez);
  flux->flux_Bz = Ey;
}

static inline void
maxwell_2d_y_flux(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  double expr1 = (c * c);
  double expr2 = (expr1 * Bz);

  flux->flux_Ex = -(expr2);
  flux->flux_Ey = 0.0;
  flux->flux_Ez = (expr1 * Bx);
  flux->flux_Bx = Ez;
  flux->flux_By = 0.0;
  flux->flux_Bz = -(Ex);
}

static inline maxwell_2d_fluxes_2D
create_fluxes()
{
  maxwell_2d_fluxes_2D fluxes;

  fluxes.x_flux = maxwell_2d_x_flux;
  fluxes.y_flux = maxwell_2d_y_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
} maxwell_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_state *U, maxwell_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_state *U, maxwell_2d_wavespeed *wavespeed);
} maxwell_2d_wavespeed_estimate_2D;

static inline void
maxwell_2d_x_wavespeed(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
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

static inline void
maxwell_2d_y_wavespeed(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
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

static inline maxwell_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  maxwell_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = maxwell_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = maxwell_2d_y_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double Ex_x;
  double Ey_x;
  double Ez_x;
  double Bx_x;
  double By_x;
  double Bz_x;
  double Ex_y;
  double Ey_y;
  double Ez_y;
  double Bx_y;
  double By_y;
  double Bz_y;
} maxwell_2d_gradient;

typedef struct {
  double diffusive_flux_Ex;
  double diffusive_flux_Ey;
  double diffusive_flux_Ez;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
} maxwell_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_state *U, maxwell_2d_gradient *DU, maxwell_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_state *U, maxwell_2d_gradient *DU, maxwell_2d_diffusive_flux *flux);
} maxwell_2d_diffusive_fluxes_2D;

static inline void
maxwell_2d_x_diffusive_flux(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_gradient *DU, maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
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
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double Ez_y = DU->Ez_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;



  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
}

static inline void
maxwell_2d_y_diffusive_flux(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_gradient *DU, maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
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
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double Ez_y = DU->Ez_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;



  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
}

static inline maxwell_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  maxwell_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = maxwell_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = maxwell_2d_y_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_Ex;
  double source_Ey;
  double source_Ez;
  double source_Bx;
  double source_By;
  double source_Bz;
} maxwell_2d_source;

static inline void
maxwell_2d_source_term(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_source *source)
{
  double x = C->x;
  double y = C->y;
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
} maxwell_2d_source_speed;

static inline void
maxwell_2d_source_speed_estimate(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_state *U, maxwell_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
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
} maxwell_2d_hll_wave;

typedef struct {
  maxwell_2d_hll_wave wave1;
  maxwell_2d_hll_wave wave2;
} maxwell_2d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
    const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
    const maxwell_2d_parameters *P, maxwell_2d_hll_wave_family *wave_family);
  void (*y_wave_family)(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
    const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
    const maxwell_2d_parameters *P, maxwell_2d_hll_wave_family *wave_family);
} maxwell_2d_hll_waves_2D;

static inline void
maxwell_2d_hll_x_wave_family(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr6 = (0.5 * (expr5 * expr1));
  double expr7 = (0.0 - 0.0);
  double expr8 = (expr3 - expr4);
  double expr9 = ((expr6 - expr7) / expr8);
  double expr10 = (Ey_R - Ey_L);
  double expr11 = (0.5 * expr10);
  double expr12 = (0.5 * (expr5 * expr10));
  double expr13 = (c * c);
  double expr14 = (expr13 * Bz_R);
  double expr15 = (expr13 * Bz_L);
  double expr16 = ((expr12 - (expr14 - expr15)) / expr8);
  double expr17 = (Ez_R - Ez_L);
  double expr18 = (0.5 * expr17);
  double expr19 = (0.5 * (expr5 * expr17));
  double expr20 = ((expr19 - (-((expr13 * By_R)) - -((expr13 * By_L)))) / expr8);
  double expr21 = (Bx_R - Bx_L);
  double expr22 = (0.5 * expr21);
  double expr23 = (0.5 * (expr5 * expr21));
  double expr24 = ((expr23 - expr7) / expr8);
  double expr25 = (By_R - By_L);
  double expr26 = (0.5 * expr25);
  double expr27 = (0.5 * (expr5 * expr25));
  double expr28 = ((expr27 - (-(Ez_R) - -(Ez_L))) / expr8);
  double expr29 = (Bz_R - Bz_L);
  double expr30 = (0.5 * expr29);
  double expr31 = (0.5 * (expr5 * expr29));
  double expr32 = ((expr31 - expr10) / expr8);
  double expr33 = ((expr6 - (-(expr14) - -(expr15))) / expr8);
  double expr34 = ((expr12 - expr7) / expr8);
  double expr35 = ((expr19 - ((expr13 * Bx_R) - (expr13 * Bx_L))) / expr8);
  double expr36 = ((expr23 - expr17) / expr8);
  double expr37 = ((expr27 - expr7) / expr8);
  double expr38 = ((expr31 - (-(Ex_R) - -(Ex_L))) / expr8);

  wave_family->wave1.wave_Ex = (expr2 + expr9);
  wave_family->wave1.wave_Ey = (expr11 + expr16);
  wave_family->wave1.wave_Ez = (expr18 + expr20);
  wave_family->wave1.wave_Bx = (expr22 + expr24);
  wave_family->wave1.wave_By = (expr26 + expr28);
  wave_family->wave1.wave_Bz = (expr30 + expr32);

  wave_family->wave2.wave_Ex = (expr2 - expr9);
  wave_family->wave2.wave_Ey = (expr11 - expr16);
  wave_family->wave2.wave_Ez = (expr18 - expr20);
  wave_family->wave2.wave_Bx = (expr22 - expr24);
  wave_family->wave2.wave_By = (expr26 - expr28);
  wave_family->wave2.wave_Bz = (expr30 - expr32);
}

static inline void
maxwell_2d_hll_y_wave_family(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr6 = (0.5 * (expr5 * expr1));
  double expr7 = (0.0 - 0.0);
  double expr8 = (expr3 - expr4);
  double expr9 = ((expr6 - expr7) / expr8);
  double expr10 = (Ey_R - Ey_L);
  double expr11 = (0.5 * expr10);
  double expr12 = (0.5 * (expr5 * expr10));
  double expr13 = (c * c);
  double expr14 = (expr13 * Bz_R);
  double expr15 = (expr13 * Bz_L);
  double expr16 = ((expr12 - (expr14 - expr15)) / expr8);
  double expr17 = (Ez_R - Ez_L);
  double expr18 = (0.5 * expr17);
  double expr19 = (0.5 * (expr5 * expr17));
  double expr20 = ((expr19 - (-((expr13 * By_R)) - -((expr13 * By_L)))) / expr8);
  double expr21 = (Bx_R - Bx_L);
  double expr22 = (0.5 * expr21);
  double expr23 = (0.5 * (expr5 * expr21));
  double expr24 = ((expr23 - expr7) / expr8);
  double expr25 = (By_R - By_L);
  double expr26 = (0.5 * expr25);
  double expr27 = (0.5 * (expr5 * expr25));
  double expr28 = ((expr27 - (-(Ez_R) - -(Ez_L))) / expr8);
  double expr29 = (Bz_R - Bz_L);
  double expr30 = (0.5 * expr29);
  double expr31 = (0.5 * (expr5 * expr29));
  double expr32 = ((expr31 - expr10) / expr8);
  double expr33 = ((expr6 - (-(expr14) - -(expr15))) / expr8);
  double expr34 = ((expr12 - expr7) / expr8);
  double expr35 = ((expr19 - ((expr13 * Bx_R) - (expr13 * Bx_L))) / expr8);
  double expr36 = ((expr23 - expr17) / expr8);
  double expr37 = ((expr27 - expr7) / expr8);
  double expr38 = ((expr31 - (-(Ex_R) - -(Ex_L))) / expr8);

  wave_family->wave1.wave_Ex = (expr2 + expr33);
  wave_family->wave1.wave_Ey = (expr11 + expr34);
  wave_family->wave1.wave_Ez = (expr18 + expr35);
  wave_family->wave1.wave_Bx = (expr22 + expr36);
  wave_family->wave1.wave_By = (expr26 + expr37);
  wave_family->wave1.wave_Bz = (expr30 + expr38);

  wave_family->wave2.wave_Ex = (expr2 - expr33);
  wave_family->wave2.wave_Ey = (expr11 - expr34);
  wave_family->wave2.wave_Ez = (expr18 - expr35);
  wave_family->wave2.wave_Bx = (expr22 - expr36);
  wave_family->wave2.wave_By = (expr26 - expr37);
  wave_family->wave2.wave_Bz = (expr30 - expr38);
}

static inline maxwell_2d_hll_waves_2D
create_waves()
{
  maxwell_2d_hll_waves_2D waves;

  waves.x_wave_family = maxwell_2d_hll_x_wave_family;
  waves.y_wave_family = maxwell_2d_hll_y_wave_family;
  
  return waves;
}

static inline bool
maxwell_2d_hll_x_waves_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_parameters *P)
{
  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
maxwell_2d_hll_y_waves_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_parameters *P)
{
  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
maxwell_2d_hll_x_waves_valid(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R, const maxwell_2d_parameters *P)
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

  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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

static inline bool
maxwell_2d_hll_y_waves_valid(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R, const maxwell_2d_parameters *P)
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

  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} maxwell_2d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
    const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
    const maxwell_2d_parameters *P, maxwell_2d_hll_speed_family *speed_family);
  void (*y_speed_family)(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
    const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
    const maxwell_2d_parameters *P, maxwell_2d_hll_speed_family *speed_family);
} maxwell_2d_hll_speeds_2D;

static inline void
maxwell_2d_hll_x_speed_family(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline void
maxwell_2d_hll_y_speed_family(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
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
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline maxwell_2d_hll_speeds_2D
create_speeds()
{
  maxwell_2d_hll_speeds_2D speeds;

  speeds.x_speed_family = maxwell_2d_hll_x_speed_family;
  speeds.y_speed_family = maxwell_2d_hll_y_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_Ex;
  double fluctuation_Ey;
  double fluctuation_Ez;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
} maxwell_2d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
    const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
    const maxwell_2d_parameters *P, maxwell_2d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
    const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
    const maxwell_2d_parameters *P, maxwell_2d_hll_fluctuation *fluctuation);
} maxwell_2d_hll_fluctuations_2D;

static inline void
maxwell_2d_hll_x_left_fluctuation(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_fluctuation *left_fluctuation)
{
  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_2d_hll_speed_family speed_family;
  maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_2d_hll_y_left_fluctuation(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_fluctuation *left_fluctuation)
{
  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_2d_hll_speed_family speed_family;
  maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_2d_hll_x_right_fluctuation(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_fluctuation *right_fluctuation)
{
  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_2d_hll_speed_family speed_family;
  maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline void
maxwell_2d_hll_y_right_fluctuation(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R,
  const maxwell_2d_parameters *P, maxwell_2d_hll_fluctuation *right_fluctuation)
{
  maxwell_2d_hll_wave_family wave_family;
  maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_2d_hll_speed_family speed_family;
  maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline maxwell_2d_hll_fluctuations_2D
create_left_fluctuations()
{
  maxwell_2d_hll_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = maxwell_2d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = maxwell_2d_hll_y_left_fluctuation;

  return left_fluctuations;
}

static inline maxwell_2d_hll_fluctuations_2D
create_right_fluctuations()
{
  maxwell_2d_hll_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = maxwell_2d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = maxwell_2d_hll_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
maxwell_2d_hll_x_left_fluctuations_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_parameters *P)
{
  maxwell_2d_hll_fluctuation left_fluctuation;
  maxwell_2d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
maxwell_2d_hll_y_left_fluctuations_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_parameters *P)
{
  maxwell_2d_hll_fluctuation left_fluctuation;
  maxwell_2d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
maxwell_2d_hll_x_right_fluctuations_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_parameters *P)
{
  maxwell_2d_hll_fluctuation right_fluctuation;
  maxwell_2d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
maxwell_2d_hll_y_right_fluctuations_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_parameters *P)
{
  maxwell_2d_hll_fluctuation right_fluctuation;
  maxwell_2d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
maxwell_2d_hll_x_fluctuations_valid(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R, const maxwell_2d_parameters *P)
{
  maxwell_2d_flux left_flux;
  maxwell_2d_x_flux(C_L, P, U_L, &left_flux);

  maxwell_2d_flux right_flux;
  maxwell_2d_x_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;

  maxwell_2d_hll_fluctuation left_fluctuation;
  maxwell_2d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  maxwell_2d_hll_fluctuation right_fluctuation;
  maxwell_2d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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

static inline bool
maxwell_2d_hll_y_fluctuations_valid(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C_R,
  const maxwell_2d_state *U_L, const maxwell_2d_state *U_R, const maxwell_2d_parameters *P)
{
  maxwell_2d_flux left_flux;
  maxwell_2d_y_flux(C_L, P, U_L, &left_flux);

  maxwell_2d_flux right_flux;
  maxwell_2d_y_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;

  maxwell_2d_hll_fluctuation left_fluctuation;
  maxwell_2d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  maxwell_2d_hll_fluctuation right_fluctuation;
  maxwell_2d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double dg_state_Ex_3;
  double dg_state_Ex_4;
  double dg_state_Ex_5;
  double dg_state_Ex_6;
  double dg_state_Ex_7;
  double dg_state_Ex_8;
  double dg_state_Ey_0;
  double dg_state_Ey_1;
  double dg_state_Ey_2;
  double dg_state_Ey_3;
  double dg_state_Ey_4;
  double dg_state_Ey_5;
  double dg_state_Ey_6;
  double dg_state_Ey_7;
  double dg_state_Ey_8;
  double dg_state_Ez_0;
  double dg_state_Ez_1;
  double dg_state_Ez_2;
  double dg_state_Ez_3;
  double dg_state_Ez_4;
  double dg_state_Ez_5;
  double dg_state_Ez_6;
  double dg_state_Ez_7;
  double dg_state_Ez_8;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_Bx_3;
  double dg_state_Bx_4;
  double dg_state_Bx_5;
  double dg_state_Bx_6;
  double dg_state_Bx_7;
  double dg_state_Bx_8;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_By_3;
  double dg_state_By_4;
  double dg_state_By_5;
  double dg_state_By_6;
  double dg_state_By_7;
  double dg_state_By_8;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_Bz_3;
  double dg_state_Bz_4;
  double dg_state_Bz_5;
  double dg_state_Bz_6;
  double dg_state_Bz_7;
  double dg_state_Bz_8;
} maxwell_2d_p2_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} maxwell_2d_p2_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, maxwell_2d_p2_modal_dg_basis *basis);
  void (*y_basis)(const double eta, maxwell_2d_p2_modal_dg_basis *basis);
} maxwell_2d_p2_modal_dg_basis_2D;

static inline void
maxwell_2d_p2_modal_dg_x_basis(const double xi, maxwell_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
maxwell_2d_p2_modal_dg_y_basis(const double eta, maxwell_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline maxwell_2d_p2_modal_dg_basis_2D
create_basis()
{
  maxwell_2d_p2_modal_dg_basis_2D basis;

  basis.x_basis = maxwell_2d_p2_modal_dg_x_basis;
  basis.y_basis = maxwell_2d_p2_modal_dg_y_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_Ex;
  double dg_reconstruction_Ey;
  double dg_reconstruction_Ez;
  double dg_reconstruction_Bx;
  double dg_reconstruction_By;
  double dg_reconstruction_Bz;
} maxwell_2d_p2_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_p2_modal_dg_state *dg_state, maxwell_2d_p2_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_p2_modal_dg_state *dg_state, maxwell_2d_p2_modal_dg_reconstruction *dg_reconstruction);
} maxwell_2d_p2_modal_dg_reconstruction_2D;

static inline void
maxwell_2d_p2_modal_dg_x_left_reconstruction(const double xi, const double eta, const maxwell_2d_coordinates *C,
  const maxwell_2d_parameters *P, const maxwell_2d_p2_modal_dg_state *dg_state,
  maxwell_2d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ey_4 = dg_state->dg_state_Ey_4;
  double Ey_5 = dg_state->dg_state_Ey_5;
  double Ey_6 = dg_state->dg_state_Ey_6;
  double Ey_7 = dg_state->dg_state_Ey_7;
  double Ey_8 = dg_state->dg_state_Ey_8;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Ez_4 = dg_state->dg_state_Ez_4;
  double Ez_5 = dg_state->dg_state_Ez_5;
  double Ez_6 = dg_state->dg_state_Ez_6;
  double Ez_7 = dg_state->dg_state_Ez_7;
  double Ez_8 = dg_state->dg_state_Ez_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;

  left_reconstruction->dg_reconstruction_Ex = (((Ex_0 - Ex_1) + Ex_2) + (eta * ((Ex_3 - Ex_4) + Ex_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Ex_6 - Ex_7) + Ex_8)));
  left_reconstruction->dg_reconstruction_Ey = (((Ey_0 - Ey_1) + Ey_2) + (eta * ((Ey_3 - Ey_4) + Ey_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Ey_6 - Ey_7) + Ey_8)));
  left_reconstruction->dg_reconstruction_Ez = (((Ez_0 - Ez_1) + Ez_2) + (eta * ((Ez_3 - Ez_4) + Ez_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Ez_6 - Ez_7) + Ez_8)));
  left_reconstruction->dg_reconstruction_Bx = (((Bx_0 - Bx_1) + Bx_2) + (eta * ((Bx_3 - Bx_4) + Bx_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Bx_6 - Bx_7) + Bx_8)));
  left_reconstruction->dg_reconstruction_By = (((By_0 - By_1) + By_2) + (eta * ((By_3 - By_4) + By_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((By_6 - By_7) + By_8)));
  left_reconstruction->dg_reconstruction_Bz = (((Bz_0 - Bz_1) + Bz_2) + (eta * ((Bz_3 - Bz_4) + Bz_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Bz_6 - Bz_7) + Bz_8)));
}

static inline void
maxwell_2d_p2_modal_dg_y_left_reconstruction(const double xi, const double eta, const maxwell_2d_coordinates *C,
  const maxwell_2d_parameters *P, const maxwell_2d_p2_modal_dg_state *dg_state,
  maxwell_2d_p2_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ey_4 = dg_state->dg_state_Ey_4;
  double Ey_5 = dg_state->dg_state_Ey_5;
  double Ey_6 = dg_state->dg_state_Ey_6;
  double Ey_7 = dg_state->dg_state_Ey_7;
  double Ey_8 = dg_state->dg_state_Ey_8;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Ez_4 = dg_state->dg_state_Ez_4;
  double Ez_5 = dg_state->dg_state_Ez_5;
  double Ez_6 = dg_state->dg_state_Ez_6;
  double Ez_7 = dg_state->dg_state_Ez_7;
  double Ez_8 = dg_state->dg_state_Ez_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;

  left_reconstruction->dg_reconstruction_Ex = (((Ex_0 - Ex_3) + Ex_6) + (xi * ((Ex_1 - Ex_4) + Ex_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ex_2 - Ex_5) + Ex_8)));
  left_reconstruction->dg_reconstruction_Ey = (((Ey_0 - Ey_3) + Ey_6) + (xi * ((Ey_1 - Ey_4) + Ey_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ey_2 - Ey_5) + Ey_8)));
  left_reconstruction->dg_reconstruction_Ez = (((Ez_0 - Ez_3) + Ez_6) + (xi * ((Ez_1 - Ez_4) + Ez_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ez_2 - Ez_5) + Ez_8)));
  left_reconstruction->dg_reconstruction_Bx = (((Bx_0 - Bx_3) + Bx_6) + (xi * ((Bx_1 - Bx_4) + Bx_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bx_2 - Bx_5) + Bx_8)));
  left_reconstruction->dg_reconstruction_By = (((By_0 - By_3) + By_6) + (xi * ((By_1 - By_4) + By_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((By_2 - By_5) + By_8)));
  left_reconstruction->dg_reconstruction_Bz = (((Bz_0 - Bz_3) + Bz_6) + (xi * ((Bz_1 - Bz_4) + Bz_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bz_2 - Bz_5) + Bz_8)));
}

static inline void
maxwell_2d_p2_modal_dg_x_right_reconstruction(const double xi, const double eta, const maxwell_2d_coordinates *C,
  const maxwell_2d_parameters *P, const maxwell_2d_p2_modal_dg_state *dg_state,
  maxwell_2d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ey_4 = dg_state->dg_state_Ey_4;
  double Ey_5 = dg_state->dg_state_Ey_5;
  double Ey_6 = dg_state->dg_state_Ey_6;
  double Ey_7 = dg_state->dg_state_Ey_7;
  double Ey_8 = dg_state->dg_state_Ey_8;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Ez_4 = dg_state->dg_state_Ez_4;
  double Ez_5 = dg_state->dg_state_Ez_5;
  double Ez_6 = dg_state->dg_state_Ez_6;
  double Ez_7 = dg_state->dg_state_Ez_7;
  double Ez_8 = dg_state->dg_state_Ez_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;

  right_reconstruction->dg_reconstruction_Ex = (((Ex_0 + Ex_1) + Ex_2) + (eta * ((Ex_3 + Ex_4) + Ex_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Ex_6 + Ex_7) + Ex_8)));
  right_reconstruction->dg_reconstruction_Ey = (((Ey_0 + Ey_1) + Ey_2) + (eta * ((Ey_3 + Ey_4) + Ey_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Ey_6 + Ey_7) + Ey_8)));
  right_reconstruction->dg_reconstruction_Ez = (((Ez_0 + Ez_1) + Ez_2) + (eta * ((Ez_3 + Ez_4) + Ez_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Ez_6 + Ez_7) + Ez_8)));
  right_reconstruction->dg_reconstruction_Bx = (((Bx_0 + Bx_1) + Bx_2) + (eta * ((Bx_3 + Bx_4) + Bx_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Bx_6 + Bx_7) + Bx_8)));
  right_reconstruction->dg_reconstruction_By = (((By_0 + By_1) + By_2) + (eta * ((By_3 + By_4) + By_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((By_6 + By_7) + By_8)));
  right_reconstruction->dg_reconstruction_Bz = (((Bz_0 + Bz_1) + Bz_2) + (eta * ((Bz_3 + Bz_4) + Bz_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Bz_6 + Bz_7) + Bz_8)));
}

static inline void
maxwell_2d_p2_modal_dg_y_right_reconstruction(const double xi, const double eta, const maxwell_2d_coordinates *C,
  const maxwell_2d_parameters *P, const maxwell_2d_p2_modal_dg_state *dg_state,
  maxwell_2d_p2_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ey_4 = dg_state->dg_state_Ey_4;
  double Ey_5 = dg_state->dg_state_Ey_5;
  double Ey_6 = dg_state->dg_state_Ey_6;
  double Ey_7 = dg_state->dg_state_Ey_7;
  double Ey_8 = dg_state->dg_state_Ey_8;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Ez_4 = dg_state->dg_state_Ez_4;
  double Ez_5 = dg_state->dg_state_Ez_5;
  double Ez_6 = dg_state->dg_state_Ez_6;
  double Ez_7 = dg_state->dg_state_Ez_7;
  double Ez_8 = dg_state->dg_state_Ez_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;

  right_reconstruction->dg_reconstruction_Ex = (((Ex_0 + Ex_3) + Ex_6) + (xi * ((Ex_1 + Ex_4) + Ex_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ex_2 + Ex_5) + Ex_8)));
  right_reconstruction->dg_reconstruction_Ey = (((Ey_0 + Ey_3) + Ey_6) + (xi * ((Ey_1 + Ey_4) + Ey_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ey_2 + Ey_5) + Ey_8)));
  right_reconstruction->dg_reconstruction_Ez = (((Ez_0 + Ez_3) + Ez_6) + (xi * ((Ez_1 + Ez_4) + Ez_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Ez_2 + Ez_5) + Ez_8)));
  right_reconstruction->dg_reconstruction_Bx = (((Bx_0 + Bx_3) + Bx_6) + (xi * ((Bx_1 + Bx_4) + Bx_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bx_2 + Bx_5) + Bx_8)));
  right_reconstruction->dg_reconstruction_By = (((By_0 + By_3) + By_6) + (xi * ((By_1 + By_4) + By_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((By_2 + By_5) + By_8)));
  right_reconstruction->dg_reconstruction_Bz = (((Bz_0 + Bz_3) + Bz_6) + (xi * ((Bz_1 + Bz_4) + Bz_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bz_2 + Bz_5) + Bz_8)));
}

static inline maxwell_2d_p2_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  maxwell_2d_p2_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = maxwell_2d_p2_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = maxwell_2d_p2_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline maxwell_2d_p2_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  maxwell_2d_p2_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = maxwell_2d_p2_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = maxwell_2d_p2_modal_dg_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_Ex_0;
  double dg_volume_integral_Ex_1;
  double dg_volume_integral_Ex_2;
  double dg_volume_integral_Ex_3;
  double dg_volume_integral_Ex_4;
  double dg_volume_integral_Ex_5;
  double dg_volume_integral_Ex_6;
  double dg_volume_integral_Ex_7;
  double dg_volume_integral_Ex_8;
  double dg_volume_integral_Ey_0;
  double dg_volume_integral_Ey_1;
  double dg_volume_integral_Ey_2;
  double dg_volume_integral_Ey_3;
  double dg_volume_integral_Ey_4;
  double dg_volume_integral_Ey_5;
  double dg_volume_integral_Ey_6;
  double dg_volume_integral_Ey_7;
  double dg_volume_integral_Ey_8;
  double dg_volume_integral_Ez_0;
  double dg_volume_integral_Ez_1;
  double dg_volume_integral_Ez_2;
  double dg_volume_integral_Ez_3;
  double dg_volume_integral_Ez_4;
  double dg_volume_integral_Ez_5;
  double dg_volume_integral_Ez_6;
  double dg_volume_integral_Ez_7;
  double dg_volume_integral_Ez_8;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_Bx_3;
  double dg_volume_integral_Bx_4;
  double dg_volume_integral_Bx_5;
  double dg_volume_integral_Bx_6;
  double dg_volume_integral_Bx_7;
  double dg_volume_integral_Bx_8;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_By_3;
  double dg_volume_integral_By_4;
  double dg_volume_integral_By_5;
  double dg_volume_integral_By_6;
  double dg_volume_integral_By_7;
  double dg_volume_integral_By_8;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_Bz_3;
  double dg_volume_integral_Bz_4;
  double dg_volume_integral_Bz_5;
  double dg_volume_integral_Bz_6;
  double dg_volume_integral_Bz_7;
  double dg_volume_integral_Bz_8;
} maxwell_2d_p2_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_p2_modal_dg_state *dg_state, maxwell_2d_p2_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
    const maxwell_2d_p2_modal_dg_state *dg_state, maxwell_2d_p2_modal_dg_volume_integral *volume_integral);
} maxwell_2d_p2_modal_dg_volume_integrals_2D;

static inline void
maxwell_2d_p2_modal_dg_x_volume_integral(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_p2_modal_dg_state *dg_state, maxwell_2d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ey_4 = dg_state->dg_state_Ey_4;
  double Ey_5 = dg_state->dg_state_Ey_5;
  double Ey_6 = dg_state->dg_state_Ey_6;
  double Ey_7 = dg_state->dg_state_Ey_7;
  double Ey_8 = dg_state->dg_state_Ey_8;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Ez_4 = dg_state->dg_state_Ez_4;
  double Ez_5 = dg_state->dg_state_Ez_5;
  double Ez_6 = dg_state->dg_state_Ez_6;
  double Ez_7 = dg_state->dg_state_Ez_7;
  double Ez_8 = dg_state->dg_state_Ez_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (c * c);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (Bz_1 * expr4);
  double expr6 = (Bz_2 * 0.4);
  double expr7 = (Bz_3 * expr4);
  double expr8 = (Bz_5 * 0.4 * expr4);
  double expr9 = (Bz_6 * 0.4);
  double expr10 = (Bz_7 * expr4 * 0.4);
  double expr11 = (Bz_8 * 0.4 * 0.4);
  double expr12 = (expr2 * (Bz_0 + expr5 + expr6 + expr7 + (Bz_4 * expr4 * expr4) + expr8 + expr9 + expr10 + expr11));
  double expr13 = (8.0 / 9.0);
  double expr14 = (Bz_2 * -0.5);
  double expr15 = (Bz_8 * -0.5 * 0.4);
  double expr16 = (expr2 * (Bz_0 + expr14 + expr7 + (Bz_5 * -0.5 * expr4) + expr9 + expr15));
  double expr17 = (Bz_1 * expr3);
  double expr18 = (Bz_7 * expr3 * 0.4);
  double expr19 = (expr2 * (Bz_0 + expr17 + expr6 + expr7 + (Bz_4 * expr3 * expr4) + expr8 + expr9 + expr18 + expr11));
  double expr20 = (Bz_6 * -0.5);
  double expr21 = (Bz_8 * 0.4 * -0.5);
  double expr22 = (expr2 * (Bz_0 + expr5 + expr6 + expr20 + (Bz_7 * expr4 * -0.5) + expr21));
  double expr23 = (expr2 * (Bz_0 + expr14 + expr20 + (Bz_8 * -0.5 * -0.5)));
  double expr24 = (expr2 * (Bz_0 + expr17 + expr6 + expr20 + (Bz_7 * expr3 * -0.5) + expr21));
  double expr25 = (Bz_3 * expr3);
  double expr26 = (Bz_5 * 0.4 * expr3);
  double expr27 = (expr2 * (Bz_0 + expr5 + expr6 + expr25 + (Bz_4 * expr4 * expr3) + expr26 + expr9 + expr10 + expr11));
  double expr28 = (expr2 * (Bz_0 + expr14 + expr25 + (Bz_5 * -0.5 * expr3) + expr9 + expr15));
  double expr29 = (expr2 * (Bz_0 + expr17 + expr6 + expr25 + (Bz_4 * expr3 * expr3) + expr26 + expr9 + expr18 +
    expr11));
  double expr30 = (By_1 * expr4);
  double expr31 = (By_2 * 0.4);
  double expr32 = (By_3 * expr4);
  double expr33 = (By_5 * 0.4 * expr4);
  double expr34 = (By_6 * 0.4);
  double expr35 = (By_7 * expr4 * 0.4);
  double expr36 = (By_8 * 0.4 * 0.4);
  double expr37 = -((expr2 * (By_0 + expr30 + expr31 + expr32 + (By_4 * expr4 * expr4) + expr33 + expr34 + expr35 +
    expr36)));
  double expr38 = (By_2 * -0.5);
  double expr39 = (By_8 * -0.5 * 0.4);
  double expr40 = -((expr2 * (By_0 + expr38 + expr32 + (By_5 * -0.5 * expr4) + expr34 + expr39)));
  double expr41 = (By_1 * expr3);
  double expr42 = (By_7 * expr3 * 0.4);
  double expr43 = -((expr2 * (By_0 + expr41 + expr31 + expr32 + (By_4 * expr3 * expr4) + expr33 + expr34 + expr42 +
    expr36)));
  double expr44 = (By_6 * -0.5);
  double expr45 = (By_8 * 0.4 * -0.5);
  double expr46 = -((expr2 * (By_0 + expr30 + expr31 + expr44 + (By_7 * expr4 * -0.5) + expr45)));
  double expr47 = -((expr2 * (By_0 + expr38 + expr44 + (By_8 * -0.5 * -0.5))));
  double expr48 = -((expr2 * (By_0 + expr41 + expr31 + expr44 + (By_7 * expr3 * -0.5) + expr45)));
  double expr49 = (By_3 * expr3);
  double expr50 = (By_5 * 0.4 * expr3);
  double expr51 = -((expr2 * (By_0 + expr30 + expr31 + expr49 + (By_4 * expr4 * expr3) + expr50 + expr34 + expr35 +
    expr36)));
  double expr52 = -((expr2 * (By_0 + expr38 + expr49 + (By_5 * -0.5 * expr3) + expr34 + expr39)));
  double expr53 = -((expr2 * (By_0 + expr41 + expr31 + expr49 + (By_4 * expr3 * expr3) + expr50 + expr34 + expr42 +
    expr36)));
  double expr54 = (Ez_1 * expr4);
  double expr55 = (Ez_2 * 0.4);
  double expr56 = (Ez_3 * expr4);
  double expr57 = (Ez_5 * 0.4 * expr4);
  double expr58 = (Ez_6 * 0.4);
  double expr59 = (Ez_7 * expr4 * 0.4);
  double expr60 = (Ez_8 * 0.4 * 0.4);
  double expr61 = (Ez_0 + expr54 + expr55 + expr56 + (Ez_4 * expr4 * expr4) + expr57 + expr58 + expr59 + expr60);
  double expr62 = -(expr61);
  double expr63 = (Ez_2 * -0.5);
  double expr64 = (Ez_8 * -0.5 * 0.4);
  double expr65 = (Ez_0 + expr63 + expr56 + (Ez_5 * -0.5 * expr4) + expr58 + expr64);
  double expr66 = -(expr65);
  double expr67 = (Ez_1 * expr3);
  double expr68 = (Ez_7 * expr3 * 0.4);
  double expr69 = (Ez_0 + expr67 + expr55 + expr56 + (Ez_4 * expr3 * expr4) + expr57 + expr58 + expr68 + expr60);
  double expr70 = -(expr69);
  double expr71 = (Ez_6 * -0.5);
  double expr72 = (Ez_8 * 0.4 * -0.5);
  double expr73 = (Ez_0 + expr54 + expr55 + expr71 + (Ez_7 * expr4 * -0.5) + expr72);
  double expr74 = -(expr73);
  double expr75 = (Ez_0 + expr63 + expr71 + (Ez_8 * -0.5 * -0.5));
  double expr76 = -(expr75);
  double expr77 = (Ez_0 + expr67 + expr55 + expr71 + (Ez_7 * expr3 * -0.5) + expr72);
  double expr78 = -(expr77);
  double expr79 = (Ez_3 * expr3);
  double expr80 = (Ez_5 * 0.4 * expr3);
  double expr81 = (Ez_0 + expr54 + expr55 + expr79 + (Ez_4 * expr4 * expr3) + expr80 + expr58 + expr59 + expr60);
  double expr82 = -(expr81);
  double expr83 = (Ez_0 + expr63 + expr79 + (Ez_5 * -0.5 * expr3) + expr58 + expr64);
  double expr84 = -(expr83);
  double expr85 = (Ez_0 + expr67 + expr55 + expr79 + (Ez_4 * expr3 * expr3) + expr80 + expr58 + expr68 + expr60);
  double expr86 = -(expr85);
  double expr87 = (Ey_1 * expr4);
  double expr88 = (Ey_2 * 0.4);
  double expr89 = (Ey_3 * expr4);
  double expr90 = (Ey_5 * 0.4 * expr4);
  double expr91 = (Ey_6 * 0.4);
  double expr92 = (Ey_7 * expr4 * 0.4);
  double expr93 = (Ey_8 * 0.4 * 0.4);
  double expr94 = (Ey_0 + expr87 + expr88 + expr89 + (Ey_4 * expr4 * expr4) + expr90 + expr91 + expr92 + expr93);
  double expr95 = (Ey_2 * -0.5);
  double expr96 = (Ey_8 * -0.5 * 0.4);
  double expr97 = (Ey_0 + expr95 + expr89 + (Ey_5 * -0.5 * expr4) + expr91 + expr96);
  double expr98 = (Ey_1 * expr3);
  double expr99 = (Ey_7 * expr3 * 0.4);
  double expr100 = (Ey_0 + expr98 + expr88 + expr89 + (Ey_4 * expr3 * expr4) + expr90 + expr91 + expr99 + expr93);
  double expr101 = (Ey_6 * -0.5);
  double expr102 = (Ey_8 * 0.4 * -0.5);
  double expr103 = (Ey_0 + expr87 + expr88 + expr101 + (Ey_7 * expr4 * -0.5) + expr102);
  double expr104 = (Ey_0 + expr95 + expr101 + (Ey_8 * -0.5 * -0.5));
  double expr105 = (Ey_0 + expr98 + expr88 + expr101 + (Ey_7 * expr3 * -0.5) + expr102);
  double expr106 = (Ey_3 * expr3);
  double expr107 = (Ey_5 * 0.4 * expr3);
  double expr108 = (Ey_0 + expr87 + expr88 + expr106 + (Ey_4 * expr4 * expr3) + expr107 + expr91 + expr92 + expr93);
  double expr109 = (Ey_0 + expr95 + expr106 + (Ey_5 * -0.5 * expr3) + expr91 + expr96);
  double expr110 = (Ey_0 + expr98 + expr88 + expr106 + (Ey_4 * expr3 * expr3) + expr107 + expr91 + expr99 + expr93);
  double expr111 = (3.0 * expr3);
  double expr112 = -(expr111);
  double expr113 = (expr112 * expr4);
  double expr114 = (expr111 * expr4);
  double expr115 = (expr112 * expr3);
  double expr116 = (expr111 * expr3);
  double expr117 = (expr112 * 0.4);
  double expr118 = (expr111 * 0.4);
  double expr119 = (expr112 * -0.5);
  double expr120 = (expr111 * -0.5);
  double expr121 = -(expr12);
  double expr122 = -(expr16);
  double expr123 = -(expr19);
  double expr124 = -(expr22);
  double expr125 = -(expr23);
  double expr126 = -(expr24);
  double expr127 = -(expr27);
  double expr128 = -(expr28);
  double expr129 = -(expr29);
  double expr130 = (Bx_1 * expr4);
  double expr131 = (Bx_2 * 0.4);
  double expr132 = (Bx_3 * expr4);
  double expr133 = (Bx_5 * 0.4 * expr4);
  double expr134 = (Bx_6 * 0.4);
  double expr135 = (Bx_7 * expr4 * 0.4);
  double expr136 = (Bx_8 * 0.4 * 0.4);
  double expr137 = (expr2 * (Bx_0 + expr130 + expr131 + expr132 + (Bx_4 * expr4 * expr4) + expr133 + expr134 + expr135 +
    expr136));
  double expr138 = (Bx_2 * -0.5);
  double expr139 = (Bx_8 * -0.5 * 0.4);
  double expr140 = (expr2 * (Bx_0 + expr138 + expr132 + (Bx_5 * -0.5 * expr4) + expr134 + expr139));
  double expr141 = (Bx_1 * expr3);
  double expr142 = (Bx_7 * expr3 * 0.4);
  double expr143 = (expr2 * (Bx_0 + expr141 + expr131 + expr132 + (Bx_4 * expr3 * expr4) + expr133 + expr134 + expr142 +
    expr136));
  double expr144 = (Bx_6 * -0.5);
  double expr145 = (Bx_8 * 0.4 * -0.5);
  double expr146 = (expr2 * (Bx_0 + expr130 + expr131 + expr144 + (Bx_7 * expr4 * -0.5) + expr145));
  double expr147 = (expr2 * (Bx_0 + expr138 + expr144 + (Bx_8 * -0.5 * -0.5)));
  double expr148 = (expr2 * (Bx_0 + expr141 + expr131 + expr144 + (Bx_7 * expr3 * -0.5) + expr145));
  double expr149 = (Bx_3 * expr3);
  double expr150 = (Bx_5 * 0.4 * expr3);
  double expr151 = (expr2 * (Bx_0 + expr130 + expr131 + expr149 + (Bx_4 * expr4 * expr3) + expr150 + expr134 + expr135 +
    expr136));
  double expr152 = (expr2 * (Bx_0 + expr138 + expr149 + (Bx_5 * -0.5 * expr3) + expr134 + expr139));
  double expr153 = (expr2 * (Bx_0 + expr141 + expr131 + expr149 + (Bx_4 * expr3 * expr3) + expr150 + expr134 + expr142 +
    expr136));
  double expr154 = (Ex_1 * expr4);
  double expr155 = (Ex_2 * 0.4);
  double expr156 = (Ex_3 * expr4);
  double expr157 = (Ex_5 * 0.4 * expr4);
  double expr158 = (Ex_6 * 0.4);
  double expr159 = (Ex_7 * expr4 * 0.4);
  double expr160 = (Ex_8 * 0.4 * 0.4);
  double expr161 = -((Ex_0 + expr154 + expr155 + expr156 + (Ex_4 * expr4 * expr4) + expr157 + expr158 + expr159 +
    expr160));
  double expr162 = (Ex_2 * -0.5);
  double expr163 = (Ex_8 * -0.5 * 0.4);
  double expr164 = -((Ex_0 + expr162 + expr156 + (Ex_5 * -0.5 * expr4) + expr158 + expr163));
  double expr165 = (Ex_1 * expr3);
  double expr166 = (Ex_7 * expr3 * 0.4);
  double expr167 = -((Ex_0 + expr165 + expr155 + expr156 + (Ex_4 * expr3 * expr4) + expr157 + expr158 + expr166 +
    expr160));
  double expr168 = (Ex_6 * -0.5);
  double expr169 = (Ex_8 * 0.4 * -0.5);
  double expr170 = -((Ex_0 + expr154 + expr155 + expr168 + (Ex_7 * expr4 * -0.5) + expr169));
  double expr171 = -((Ex_0 + expr162 + expr168 + (Ex_8 * -0.5 * -0.5)));
  double expr172 = -((Ex_0 + expr165 + expr155 + expr168 + (Ex_7 * expr3 * -0.5) + expr169));
  double expr173 = (Ex_3 * expr3);
  double expr174 = (Ex_5 * 0.4 * expr3);
  double expr175 = -((Ex_0 + expr154 + expr155 + expr173 + (Ex_4 * expr4 * expr3) + expr174 + expr158 + expr159 +
    expr160));
  double expr176 = -((Ex_0 + expr162 + expr173 + (Ex_5 * -0.5 * expr3) + expr158 + expr163));
  double expr177 = -((Ex_0 + expr165 + expr155 + expr173 + (Ex_4 * expr3 * expr3) + expr174 + expr158 + expr166 +
    expr160));
  double expr178 = (expr4 * expr112);
  double expr179 = (expr3 * expr112);
  double expr180 = (expr4 * expr111);
  double expr181 = (expr3 * expr111);
  double expr182 = (0.4 * expr112);
  double expr183 = (-0.5 * expr112);
  double expr184 = (0.4 * expr111);
  double expr185 = (-0.5 * expr111);

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = 0.0;
  volume_integral->dg_volume_integral_Ex_2 = 0.0;
  volume_integral->dg_volume_integral_Ex_3 = 0.0;
  volume_integral->dg_volume_integral_Ex_4 = 0.0;
  volume_integral->dg_volume_integral_Ex_5 = 0.0;
  volume_integral->dg_volume_integral_Ex_6 = 0.0;
  volume_integral->dg_volume_integral_Ex_7 = 0.0;
  volume_integral->dg_volume_integral_Ex_8 = 0.0;

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 *
    expr19) + (expr1 * expr13 * expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 *
    expr27) + (expr13 * expr1 * expr28) + (expr1 * expr1 * expr29));
  volume_integral->dg_volume_integral_Ey_2 = ((expr1 * expr1 * expr112 * expr12) + (expr1 * expr1 * expr111 * expr19) +
    (expr1 * expr13 * expr112 * expr22) + (expr1 * expr13 * expr111 * expr24) + (expr1 * expr1 * expr112 * expr27) +
    (expr1 * expr1 * expr111 * expr29));
  volume_integral->dg_volume_integral_Ey_3 = 0.0;
  volume_integral->dg_volume_integral_Ey_4 = ((expr1 * expr1 * expr4 * expr12) + (expr13 * expr1 * expr4 * expr16) +
    (expr1 * expr1 * expr4 * expr19) + (expr1 * expr1 * expr3 * expr27) + (expr13 * expr1 * expr3 * expr28) + (expr1 *
    expr1 * expr3 * expr29));
  volume_integral->dg_volume_integral_Ey_5 = ((expr1 * expr1 * expr113 * expr12) + (expr1 * expr1 * expr114 * expr19) +
    (expr1 * expr1 * expr115 * expr27) + (expr1 * expr1 * expr116 * expr29));
  volume_integral->dg_volume_integral_Ey_6 = 0.0;
  volume_integral->dg_volume_integral_Ey_7 = ((expr1 * expr1 * 0.4 * expr12) + (expr13 * expr1 * 0.4 * expr16) + (expr1
    * expr1 * 0.4 * expr19) + (expr1 * expr13 * -0.5 * expr22) + (expr13 * expr13 * -0.5 * expr23) + (expr1 * expr13 *
    -0.5 * expr24) + (expr1 * expr1 * 0.4 * expr27) + (expr13 * expr1 * 0.4 * expr28) + (expr1 * expr1 * 0.4 * expr29));
  volume_integral->dg_volume_integral_Ey_8 = ((expr1 * expr1 * expr117 * expr12) + (expr1 * expr1 * expr118 * expr19) +
    (expr1 * expr13 * expr119 * expr22) + (expr1 * expr13 * expr120 * expr24) + (expr1 * expr1 * expr117 * expr27) +
    (expr1 * expr1 * expr118 * expr29));

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = ((expr1 * expr1 * expr37) + (expr13 * expr1 * expr40) + (expr1 * expr1 *
    expr43) + (expr1 * expr13 * expr46) + (expr13 * expr13 * expr47) + (expr1 * expr13 * expr48) + (expr1 * expr1 *
    expr51) + (expr13 * expr1 * expr52) + (expr1 * expr1 * expr53));
  volume_integral->dg_volume_integral_Ez_2 = ((expr1 * expr1 * expr112 * expr37) + (expr1 * expr1 * expr111 * expr43) +
    (expr1 * expr13 * expr112 * expr46) + (expr1 * expr13 * expr111 * expr48) + (expr1 * expr1 * expr112 * expr51) +
    (expr1 * expr1 * expr111 * expr53));
  volume_integral->dg_volume_integral_Ez_3 = 0.0;
  volume_integral->dg_volume_integral_Ez_4 = ((expr1 * expr1 * expr4 * expr37) + (expr13 * expr1 * expr4 * expr40) +
    (expr1 * expr1 * expr4 * expr43) + (expr1 * expr1 * expr3 * expr51) + (expr13 * expr1 * expr3 * expr52) + (expr1 *
    expr1 * expr3 * expr53));
  volume_integral->dg_volume_integral_Ez_5 = ((expr1 * expr1 * expr113 * expr37) + (expr1 * expr1 * expr114 * expr43) +
    (expr1 * expr1 * expr115 * expr51) + (expr1 * expr1 * expr116 * expr53));
  volume_integral->dg_volume_integral_Ez_6 = 0.0;
  volume_integral->dg_volume_integral_Ez_7 = ((expr1 * expr1 * 0.4 * expr37) + (expr13 * expr1 * 0.4 * expr40) + (expr1
    * expr1 * 0.4 * expr43) + (expr1 * expr13 * -0.5 * expr46) + (expr13 * expr13 * -0.5 * expr47) + (expr1 * expr13 *
    -0.5 * expr48) + (expr1 * expr1 * 0.4 * expr51) + (expr13 * expr1 * 0.4 * expr52) + (expr1 * expr1 * 0.4 * expr53));
  volume_integral->dg_volume_integral_Ez_8 = ((expr1 * expr1 * expr117 * expr37) + (expr1 * expr1 * expr118 * expr43) +
    (expr1 * expr13 * expr119 * expr46) + (expr1 * expr13 * expr120 * expr48) + (expr1 * expr1 * expr117 * expr51) +
    (expr1 * expr1 * expr118 * expr53));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = 0.0;
  volume_integral->dg_volume_integral_Bx_4 = 0.0;
  volume_integral->dg_volume_integral_Bx_5 = 0.0;
  volume_integral->dg_volume_integral_Bx_6 = 0.0;
  volume_integral->dg_volume_integral_Bx_7 = 0.0;
  volume_integral->dg_volume_integral_Bx_8 = 0.0;

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr1 * expr1 * expr62) + (expr13 * expr1 * expr66) + (expr1 * expr1 *
    expr70) + (expr1 * expr13 * expr74) + (expr13 * expr13 * expr76) + (expr1 * expr13 * expr78) + (expr1 * expr1 *
    expr82) + (expr13 * expr1 * expr84) + (expr1 * expr1 * expr86));
  volume_integral->dg_volume_integral_By_2 = ((expr1 * expr1 * expr112 * expr62) + (expr1 * expr1 * expr111 * expr70) +
    (expr1 * expr13 * expr112 * expr74) + (expr1 * expr13 * expr111 * expr78) + (expr1 * expr1 * expr112 * expr82) +
    (expr1 * expr1 * expr111 * expr86));
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = ((expr1 * expr1 * expr4 * expr62) + (expr13 * expr1 * expr4 * expr66) +
    (expr1 * expr1 * expr4 * expr70) + (expr1 * expr1 * expr3 * expr82) + (expr13 * expr1 * expr3 * expr84) + (expr1 *
    expr1 * expr3 * expr86));
  volume_integral->dg_volume_integral_By_5 = ((expr1 * expr1 * expr113 * expr62) + (expr1 * expr1 * expr114 * expr70) +
    (expr1 * expr1 * expr115 * expr82) + (expr1 * expr1 * expr116 * expr86));
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * 0.4 * expr62) + (expr13 * expr1 * 0.4 * expr66) + (expr1
    * expr1 * 0.4 * expr70) + (expr1 * expr13 * -0.5 * expr74) + (expr13 * expr13 * -0.5 * expr76) + (expr1 * expr13 *
    -0.5 * expr78) + (expr1 * expr1 * 0.4 * expr82) + (expr13 * expr1 * 0.4 * expr84) + (expr1 * expr1 * 0.4 * expr86));
  volume_integral->dg_volume_integral_By_8 = ((expr1 * expr1 * expr117 * expr62) + (expr1 * expr1 * expr118 * expr70) +
    (expr1 * expr13 * expr119 * expr74) + (expr1 * expr13 * expr120 * expr78) + (expr1 * expr1 * expr117 * expr82) +
    (expr1 * expr1 * expr118 * expr86));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr1 * expr1 * expr94) + (expr13 * expr1 * expr97) + (expr1 * expr1 *
    expr100) + (expr1 * expr13 * expr103) + (expr13 * expr13 * expr104) + (expr1 * expr13 * expr105) + (expr1 * expr1 *
    expr108) + (expr13 * expr1 * expr109) + (expr1 * expr1 * expr110));
  volume_integral->dg_volume_integral_Bz_2 = ((expr1 * expr1 * expr112 * expr94) + (expr1 * expr1 * expr111 * expr100) +
    (expr1 * expr13 * expr112 * expr103) + (expr1 * expr13 * expr111 * expr105) + (expr1 * expr1 * expr112 * expr108) +
    (expr1 * expr1 * expr111 * expr110));
  volume_integral->dg_volume_integral_Bz_3 = 0.0;
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * expr94) + (expr13 * expr1 * expr4 * expr97) +
    (expr1 * expr1 * expr4 * expr100) + (expr1 * expr1 * expr3 * expr108) + (expr13 * expr1 * expr3 * expr109) + (expr1
    * expr1 * expr3 * expr110));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * expr113 * expr94) + (expr1 * expr1 * expr114 * expr100) +
    (expr1 * expr1 * expr115 * expr108) + (expr1 * expr1 * expr116 * expr110));
  volume_integral->dg_volume_integral_Bz_6 = 0.0;
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * 0.4 * expr94) + (expr13 * expr1 * 0.4 * expr97) + (expr1
    * expr1 * 0.4 * expr100) + (expr1 * expr13 * -0.5 * expr103) + (expr13 * expr13 * -0.5 * expr104) + (expr1 * expr13
    * -0.5 * expr105) + (expr1 * expr1 * 0.4 * expr108) + (expr13 * expr1 * 0.4 * expr109) + (expr1 * expr1 * 0.4 *
    expr110));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr117 * expr94) + (expr1 * expr1 * expr118 * expr100) +
    (expr1 * expr13 * expr119 * expr103) + (expr1 * expr13 * expr120 * expr105) + (expr1 * expr1 * expr117 * expr108) +
    (expr1 * expr1 * expr118 * expr110));
}

static inline void
maxwell_2d_p2_modal_dg_y_volume_integral(const maxwell_2d_coordinates *C, const maxwell_2d_parameters *P,
  const maxwell_2d_p2_modal_dg_state *dg_state, maxwell_2d_p2_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ex_4 = dg_state->dg_state_Ex_4;
  double Ex_5 = dg_state->dg_state_Ex_5;
  double Ex_6 = dg_state->dg_state_Ex_6;
  double Ex_7 = dg_state->dg_state_Ex_7;
  double Ex_8 = dg_state->dg_state_Ex_8;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ey_4 = dg_state->dg_state_Ey_4;
  double Ey_5 = dg_state->dg_state_Ey_5;
  double Ey_6 = dg_state->dg_state_Ey_6;
  double Ey_7 = dg_state->dg_state_Ey_7;
  double Ey_8 = dg_state->dg_state_Ey_8;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Ez_4 = dg_state->dg_state_Ez_4;
  double Ez_5 = dg_state->dg_state_Ez_5;
  double Ez_6 = dg_state->dg_state_Ez_6;
  double Ez_7 = dg_state->dg_state_Ez_7;
  double Ez_8 = dg_state->dg_state_Ez_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (c * c);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (Bz_1 * expr4);
  double expr6 = (Bz_2 * 0.4);
  double expr7 = (Bz_3 * expr4);
  double expr8 = (Bz_5 * 0.4 * expr4);
  double expr9 = (Bz_6 * 0.4);
  double expr10 = (Bz_7 * expr4 * 0.4);
  double expr11 = (Bz_8 * 0.4 * 0.4);
  double expr12 = (expr2 * (Bz_0 + expr5 + expr6 + expr7 + (Bz_4 * expr4 * expr4) + expr8 + expr9 + expr10 + expr11));
  double expr13 = (8.0 / 9.0);
  double expr14 = (Bz_2 * -0.5);
  double expr15 = (Bz_8 * -0.5 * 0.4);
  double expr16 = (expr2 * (Bz_0 + expr14 + expr7 + (Bz_5 * -0.5 * expr4) + expr9 + expr15));
  double expr17 = (Bz_1 * expr3);
  double expr18 = (Bz_7 * expr3 * 0.4);
  double expr19 = (expr2 * (Bz_0 + expr17 + expr6 + expr7 + (Bz_4 * expr3 * expr4) + expr8 + expr9 + expr18 + expr11));
  double expr20 = (Bz_6 * -0.5);
  double expr21 = (Bz_8 * 0.4 * -0.5);
  double expr22 = (expr2 * (Bz_0 + expr5 + expr6 + expr20 + (Bz_7 * expr4 * -0.5) + expr21));
  double expr23 = (expr2 * (Bz_0 + expr14 + expr20 + (Bz_8 * -0.5 * -0.5)));
  double expr24 = (expr2 * (Bz_0 + expr17 + expr6 + expr20 + (Bz_7 * expr3 * -0.5) + expr21));
  double expr25 = (Bz_3 * expr3);
  double expr26 = (Bz_5 * 0.4 * expr3);
  double expr27 = (expr2 * (Bz_0 + expr5 + expr6 + expr25 + (Bz_4 * expr4 * expr3) + expr26 + expr9 + expr10 + expr11));
  double expr28 = (expr2 * (Bz_0 + expr14 + expr25 + (Bz_5 * -0.5 * expr3) + expr9 + expr15));
  double expr29 = (expr2 * (Bz_0 + expr17 + expr6 + expr25 + (Bz_4 * expr3 * expr3) + expr26 + expr9 + expr18 +
    expr11));
  double expr30 = (By_1 * expr4);
  double expr31 = (By_2 * 0.4);
  double expr32 = (By_3 * expr4);
  double expr33 = (By_5 * 0.4 * expr4);
  double expr34 = (By_6 * 0.4);
  double expr35 = (By_7 * expr4 * 0.4);
  double expr36 = (By_8 * 0.4 * 0.4);
  double expr37 = -((expr2 * (By_0 + expr30 + expr31 + expr32 + (By_4 * expr4 * expr4) + expr33 + expr34 + expr35 +
    expr36)));
  double expr38 = (By_2 * -0.5);
  double expr39 = (By_8 * -0.5 * 0.4);
  double expr40 = -((expr2 * (By_0 + expr38 + expr32 + (By_5 * -0.5 * expr4) + expr34 + expr39)));
  double expr41 = (By_1 * expr3);
  double expr42 = (By_7 * expr3 * 0.4);
  double expr43 = -((expr2 * (By_0 + expr41 + expr31 + expr32 + (By_4 * expr3 * expr4) + expr33 + expr34 + expr42 +
    expr36)));
  double expr44 = (By_6 * -0.5);
  double expr45 = (By_8 * 0.4 * -0.5);
  double expr46 = -((expr2 * (By_0 + expr30 + expr31 + expr44 + (By_7 * expr4 * -0.5) + expr45)));
  double expr47 = -((expr2 * (By_0 + expr38 + expr44 + (By_8 * -0.5 * -0.5))));
  double expr48 = -((expr2 * (By_0 + expr41 + expr31 + expr44 + (By_7 * expr3 * -0.5) + expr45)));
  double expr49 = (By_3 * expr3);
  double expr50 = (By_5 * 0.4 * expr3);
  double expr51 = -((expr2 * (By_0 + expr30 + expr31 + expr49 + (By_4 * expr4 * expr3) + expr50 + expr34 + expr35 +
    expr36)));
  double expr52 = -((expr2 * (By_0 + expr38 + expr49 + (By_5 * -0.5 * expr3) + expr34 + expr39)));
  double expr53 = -((expr2 * (By_0 + expr41 + expr31 + expr49 + (By_4 * expr3 * expr3) + expr50 + expr34 + expr42 +
    expr36)));
  double expr54 = (Ez_1 * expr4);
  double expr55 = (Ez_2 * 0.4);
  double expr56 = (Ez_3 * expr4);
  double expr57 = (Ez_5 * 0.4 * expr4);
  double expr58 = (Ez_6 * 0.4);
  double expr59 = (Ez_7 * expr4 * 0.4);
  double expr60 = (Ez_8 * 0.4 * 0.4);
  double expr61 = (Ez_0 + expr54 + expr55 + expr56 + (Ez_4 * expr4 * expr4) + expr57 + expr58 + expr59 + expr60);
  double expr62 = -(expr61);
  double expr63 = (Ez_2 * -0.5);
  double expr64 = (Ez_8 * -0.5 * 0.4);
  double expr65 = (Ez_0 + expr63 + expr56 + (Ez_5 * -0.5 * expr4) + expr58 + expr64);
  double expr66 = -(expr65);
  double expr67 = (Ez_1 * expr3);
  double expr68 = (Ez_7 * expr3 * 0.4);
  double expr69 = (Ez_0 + expr67 + expr55 + expr56 + (Ez_4 * expr3 * expr4) + expr57 + expr58 + expr68 + expr60);
  double expr70 = -(expr69);
  double expr71 = (Ez_6 * -0.5);
  double expr72 = (Ez_8 * 0.4 * -0.5);
  double expr73 = (Ez_0 + expr54 + expr55 + expr71 + (Ez_7 * expr4 * -0.5) + expr72);
  double expr74 = -(expr73);
  double expr75 = (Ez_0 + expr63 + expr71 + (Ez_8 * -0.5 * -0.5));
  double expr76 = -(expr75);
  double expr77 = (Ez_0 + expr67 + expr55 + expr71 + (Ez_7 * expr3 * -0.5) + expr72);
  double expr78 = -(expr77);
  double expr79 = (Ez_3 * expr3);
  double expr80 = (Ez_5 * 0.4 * expr3);
  double expr81 = (Ez_0 + expr54 + expr55 + expr79 + (Ez_4 * expr4 * expr3) + expr80 + expr58 + expr59 + expr60);
  double expr82 = -(expr81);
  double expr83 = (Ez_0 + expr63 + expr79 + (Ez_5 * -0.5 * expr3) + expr58 + expr64);
  double expr84 = -(expr83);
  double expr85 = (Ez_0 + expr67 + expr55 + expr79 + (Ez_4 * expr3 * expr3) + expr80 + expr58 + expr68 + expr60);
  double expr86 = -(expr85);
  double expr87 = (Ey_1 * expr4);
  double expr88 = (Ey_2 * 0.4);
  double expr89 = (Ey_3 * expr4);
  double expr90 = (Ey_5 * 0.4 * expr4);
  double expr91 = (Ey_6 * 0.4);
  double expr92 = (Ey_7 * expr4 * 0.4);
  double expr93 = (Ey_8 * 0.4 * 0.4);
  double expr94 = (Ey_0 + expr87 + expr88 + expr89 + (Ey_4 * expr4 * expr4) + expr90 + expr91 + expr92 + expr93);
  double expr95 = (Ey_2 * -0.5);
  double expr96 = (Ey_8 * -0.5 * 0.4);
  double expr97 = (Ey_0 + expr95 + expr89 + (Ey_5 * -0.5 * expr4) + expr91 + expr96);
  double expr98 = (Ey_1 * expr3);
  double expr99 = (Ey_7 * expr3 * 0.4);
  double expr100 = (Ey_0 + expr98 + expr88 + expr89 + (Ey_4 * expr3 * expr4) + expr90 + expr91 + expr99 + expr93);
  double expr101 = (Ey_6 * -0.5);
  double expr102 = (Ey_8 * 0.4 * -0.5);
  double expr103 = (Ey_0 + expr87 + expr88 + expr101 + (Ey_7 * expr4 * -0.5) + expr102);
  double expr104 = (Ey_0 + expr95 + expr101 + (Ey_8 * -0.5 * -0.5));
  double expr105 = (Ey_0 + expr98 + expr88 + expr101 + (Ey_7 * expr3 * -0.5) + expr102);
  double expr106 = (Ey_3 * expr3);
  double expr107 = (Ey_5 * 0.4 * expr3);
  double expr108 = (Ey_0 + expr87 + expr88 + expr106 + (Ey_4 * expr4 * expr3) + expr107 + expr91 + expr92 + expr93);
  double expr109 = (Ey_0 + expr95 + expr106 + (Ey_5 * -0.5 * expr3) + expr91 + expr96);
  double expr110 = (Ey_0 + expr98 + expr88 + expr106 + (Ey_4 * expr3 * expr3) + expr107 + expr91 + expr99 + expr93);
  double expr111 = (3.0 * expr3);
  double expr112 = -(expr111);
  double expr113 = (expr112 * expr4);
  double expr114 = (expr111 * expr4);
  double expr115 = (expr112 * expr3);
  double expr116 = (expr111 * expr3);
  double expr117 = (expr112 * 0.4);
  double expr118 = (expr111 * 0.4);
  double expr119 = (expr112 * -0.5);
  double expr120 = (expr111 * -0.5);
  double expr121 = -(expr12);
  double expr122 = -(expr16);
  double expr123 = -(expr19);
  double expr124 = -(expr22);
  double expr125 = -(expr23);
  double expr126 = -(expr24);
  double expr127 = -(expr27);
  double expr128 = -(expr28);
  double expr129 = -(expr29);
  double expr130 = (Bx_1 * expr4);
  double expr131 = (Bx_2 * 0.4);
  double expr132 = (Bx_3 * expr4);
  double expr133 = (Bx_5 * 0.4 * expr4);
  double expr134 = (Bx_6 * 0.4);
  double expr135 = (Bx_7 * expr4 * 0.4);
  double expr136 = (Bx_8 * 0.4 * 0.4);
  double expr137 = (expr2 * (Bx_0 + expr130 + expr131 + expr132 + (Bx_4 * expr4 * expr4) + expr133 + expr134 + expr135 +
    expr136));
  double expr138 = (Bx_2 * -0.5);
  double expr139 = (Bx_8 * -0.5 * 0.4);
  double expr140 = (expr2 * (Bx_0 + expr138 + expr132 + (Bx_5 * -0.5 * expr4) + expr134 + expr139));
  double expr141 = (Bx_1 * expr3);
  double expr142 = (Bx_7 * expr3 * 0.4);
  double expr143 = (expr2 * (Bx_0 + expr141 + expr131 + expr132 + (Bx_4 * expr3 * expr4) + expr133 + expr134 + expr142 +
    expr136));
  double expr144 = (Bx_6 * -0.5);
  double expr145 = (Bx_8 * 0.4 * -0.5);
  double expr146 = (expr2 * (Bx_0 + expr130 + expr131 + expr144 + (Bx_7 * expr4 * -0.5) + expr145));
  double expr147 = (expr2 * (Bx_0 + expr138 + expr144 + (Bx_8 * -0.5 * -0.5)));
  double expr148 = (expr2 * (Bx_0 + expr141 + expr131 + expr144 + (Bx_7 * expr3 * -0.5) + expr145));
  double expr149 = (Bx_3 * expr3);
  double expr150 = (Bx_5 * 0.4 * expr3);
  double expr151 = (expr2 * (Bx_0 + expr130 + expr131 + expr149 + (Bx_4 * expr4 * expr3) + expr150 + expr134 + expr135 +
    expr136));
  double expr152 = (expr2 * (Bx_0 + expr138 + expr149 + (Bx_5 * -0.5 * expr3) + expr134 + expr139));
  double expr153 = (expr2 * (Bx_0 + expr141 + expr131 + expr149 + (Bx_4 * expr3 * expr3) + expr150 + expr134 + expr142 +
    expr136));
  double expr154 = (Ex_1 * expr4);
  double expr155 = (Ex_2 * 0.4);
  double expr156 = (Ex_3 * expr4);
  double expr157 = (Ex_5 * 0.4 * expr4);
  double expr158 = (Ex_6 * 0.4);
  double expr159 = (Ex_7 * expr4 * 0.4);
  double expr160 = (Ex_8 * 0.4 * 0.4);
  double expr161 = -((Ex_0 + expr154 + expr155 + expr156 + (Ex_4 * expr4 * expr4) + expr157 + expr158 + expr159 +
    expr160));
  double expr162 = (Ex_2 * -0.5);
  double expr163 = (Ex_8 * -0.5 * 0.4);
  double expr164 = -((Ex_0 + expr162 + expr156 + (Ex_5 * -0.5 * expr4) + expr158 + expr163));
  double expr165 = (Ex_1 * expr3);
  double expr166 = (Ex_7 * expr3 * 0.4);
  double expr167 = -((Ex_0 + expr165 + expr155 + expr156 + (Ex_4 * expr3 * expr4) + expr157 + expr158 + expr166 +
    expr160));
  double expr168 = (Ex_6 * -0.5);
  double expr169 = (Ex_8 * 0.4 * -0.5);
  double expr170 = -((Ex_0 + expr154 + expr155 + expr168 + (Ex_7 * expr4 * -0.5) + expr169));
  double expr171 = -((Ex_0 + expr162 + expr168 + (Ex_8 * -0.5 * -0.5)));
  double expr172 = -((Ex_0 + expr165 + expr155 + expr168 + (Ex_7 * expr3 * -0.5) + expr169));
  double expr173 = (Ex_3 * expr3);
  double expr174 = (Ex_5 * 0.4 * expr3);
  double expr175 = -((Ex_0 + expr154 + expr155 + expr173 + (Ex_4 * expr4 * expr3) + expr174 + expr158 + expr159 +
    expr160));
  double expr176 = -((Ex_0 + expr162 + expr173 + (Ex_5 * -0.5 * expr3) + expr158 + expr163));
  double expr177 = -((Ex_0 + expr165 + expr155 + expr173 + (Ex_4 * expr3 * expr3) + expr174 + expr158 + expr166 +
    expr160));
  double expr178 = (expr4 * expr112);
  double expr179 = (expr3 * expr112);
  double expr180 = (expr4 * expr111);
  double expr181 = (expr3 * expr111);
  double expr182 = (0.4 * expr112);
  double expr183 = (-0.5 * expr112);
  double expr184 = (0.4 * expr111);
  double expr185 = (-0.5 * expr111);

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = 0.0;
  volume_integral->dg_volume_integral_Ex_2 = 0.0;
  volume_integral->dg_volume_integral_Ex_3 = ((expr1 * expr1 * expr121) + (expr13 * expr1 * expr122) + (expr1 * expr1 *
    expr123) + (expr1 * expr13 * expr124) + (expr13 * expr13 * expr125) + (expr1 * expr13 * expr126) + (expr1 * expr1 *
    expr127) + (expr13 * expr1 * expr128) + (expr1 * expr1 * expr129));
  volume_integral->dg_volume_integral_Ex_4 = ((expr1 * expr1 * expr4 * expr121) + (expr1 * expr1 * expr3 * expr123) +
    (expr1 * expr13 * expr4 * expr124) + (expr1 * expr13 * expr3 * expr126) + (expr1 * expr1 * expr4 * expr127) + (expr1
    * expr1 * expr3 * expr129));
  volume_integral->dg_volume_integral_Ex_5 = ((expr1 * expr1 * 0.4 * expr121) + (expr13 * expr1 * -0.5 * expr122) +
    (expr1 * expr1 * 0.4 * expr123) + (expr1 * expr13 * 0.4 * expr124) + (expr13 * expr13 * -0.5 * expr125) + (expr1 *
    expr13 * 0.4 * expr126) + (expr1 * expr1 * 0.4 * expr127) + (expr13 * expr1 * -0.5 * expr128) + (expr1 * expr1 * 0.4
    * expr129));
  volume_integral->dg_volume_integral_Ex_6 = ((expr1 * expr1 * expr112 * expr121) + (expr13 * expr1 * expr112 * expr122)
    + (expr1 * expr1 * expr112 * expr123) + (expr1 * expr1 * expr111 * expr127) + (expr13 * expr1 * expr111 * expr128) +
    (expr1 * expr1 * expr111 * expr129));
  volume_integral->dg_volume_integral_Ex_7 = ((expr1 * expr1 * expr178 * expr121) + (expr1 * expr1 * expr179 * expr123)
    + (expr1 * expr1 * expr180 * expr127) + (expr1 * expr1 * expr181 * expr129));
  volume_integral->dg_volume_integral_Ex_8 = ((expr1 * expr1 * expr182 * expr121) + (expr13 * expr1 * expr183 * expr122)
    + (expr1 * expr1 * expr182 * expr123) + (expr1 * expr1 * expr184 * expr127) + (expr13 * expr1 * expr185 * expr128) +
    (expr1 * expr1 * expr184 * expr129));

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = 0.0;
  volume_integral->dg_volume_integral_Ey_2 = 0.0;
  volume_integral->dg_volume_integral_Ey_3 = 0.0;
  volume_integral->dg_volume_integral_Ey_4 = 0.0;
  volume_integral->dg_volume_integral_Ey_5 = 0.0;
  volume_integral->dg_volume_integral_Ey_6 = 0.0;
  volume_integral->dg_volume_integral_Ey_7 = 0.0;
  volume_integral->dg_volume_integral_Ey_8 = 0.0;

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = 0.0;
  volume_integral->dg_volume_integral_Ez_2 = 0.0;
  volume_integral->dg_volume_integral_Ez_3 = ((expr1 * expr1 * expr137) + (expr13 * expr1 * expr140) + (expr1 * expr1 *
    expr143) + (expr1 * expr13 * expr146) + (expr13 * expr13 * expr147) + (expr1 * expr13 * expr148) + (expr1 * expr1 *
    expr151) + (expr13 * expr1 * expr152) + (expr1 * expr1 * expr153));
  volume_integral->dg_volume_integral_Ez_4 = ((expr1 * expr1 * expr4 * expr137) + (expr1 * expr1 * expr3 * expr143) +
    (expr1 * expr13 * expr4 * expr146) + (expr1 * expr13 * expr3 * expr148) + (expr1 * expr1 * expr4 * expr151) + (expr1
    * expr1 * expr3 * expr153));
  volume_integral->dg_volume_integral_Ez_5 = ((expr1 * expr1 * 0.4 * expr137) + (expr13 * expr1 * -0.5 * expr140) +
    (expr1 * expr1 * 0.4 * expr143) + (expr1 * expr13 * 0.4 * expr146) + (expr13 * expr13 * -0.5 * expr147) + (expr1 *
    expr13 * 0.4 * expr148) + (expr1 * expr1 * 0.4 * expr151) + (expr13 * expr1 * -0.5 * expr152) + (expr1 * expr1 * 0.4
    * expr153));
  volume_integral->dg_volume_integral_Ez_6 = ((expr1 * expr1 * expr112 * expr137) + (expr13 * expr1 * expr112 * expr140)
    + (expr1 * expr1 * expr112 * expr143) + (expr1 * expr1 * expr111 * expr151) + (expr13 * expr1 * expr111 * expr152) +
    (expr1 * expr1 * expr111 * expr153));
  volume_integral->dg_volume_integral_Ez_7 = ((expr1 * expr1 * expr178 * expr137) + (expr1 * expr1 * expr179 * expr143)
    + (expr1 * expr1 * expr180 * expr151) + (expr1 * expr1 * expr181 * expr153));
  volume_integral->dg_volume_integral_Ez_8 = ((expr1 * expr1 * expr182 * expr137) + (expr13 * expr1 * expr183 * expr140)
    + (expr1 * expr1 * expr182 * expr143) + (expr1 * expr1 * expr184 * expr151) + (expr13 * expr1 * expr185 * expr152) +
    (expr1 * expr1 * expr184 * expr153));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = ((expr1 * expr1 * expr61) + (expr13 * expr1 * expr65) + (expr1 * expr1 *
    expr69) + (expr1 * expr13 * expr73) + (expr13 * expr13 * expr75) + (expr1 * expr13 * expr77) + (expr1 * expr1 *
    expr81) + (expr13 * expr1 * expr83) + (expr1 * expr1 * expr85));
  volume_integral->dg_volume_integral_Bx_4 = ((expr1 * expr1 * expr4 * expr61) + (expr1 * expr1 * expr3 * expr69) +
    (expr1 * expr13 * expr4 * expr73) + (expr1 * expr13 * expr3 * expr77) + (expr1 * expr1 * expr4 * expr81) + (expr1 *
    expr1 * expr3 * expr85));
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * 0.4 * expr61) + (expr13 * expr1 * -0.5 * expr65) + (expr1
    * expr1 * 0.4 * expr69) + (expr1 * expr13 * 0.4 * expr73) + (expr13 * expr13 * -0.5 * expr75) + (expr1 * expr13 *
    0.4 * expr77) + (expr1 * expr1 * 0.4 * expr81) + (expr13 * expr1 * -0.5 * expr83) + (expr1 * expr1 * 0.4 * expr85));
  volume_integral->dg_volume_integral_Bx_6 = ((expr1 * expr1 * expr112 * expr61) + (expr13 * expr1 * expr112 * expr65) +
    (expr1 * expr1 * expr112 * expr69) + (expr1 * expr1 * expr111 * expr81) + (expr13 * expr1 * expr111 * expr83) +
    (expr1 * expr1 * expr111 * expr85));
  volume_integral->dg_volume_integral_Bx_7 = ((expr1 * expr1 * expr178 * expr61) + (expr1 * expr1 * expr179 * expr69) +
    (expr1 * expr1 * expr180 * expr81) + (expr1 * expr1 * expr181 * expr85));
  volume_integral->dg_volume_integral_Bx_8 = ((expr1 * expr1 * expr182 * expr61) + (expr13 * expr1 * expr183 * expr65) +
    (expr1 * expr1 * expr182 * expr69) + (expr1 * expr1 * expr184 * expr81) + (expr13 * expr1 * expr185 * expr83) +
    (expr1 * expr1 * expr184 * expr85));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = 0.0;
  volume_integral->dg_volume_integral_By_5 = 0.0;
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = 0.0;
  volume_integral->dg_volume_integral_By_8 = 0.0;

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = ((expr1 * expr1 * expr161) + (expr13 * expr1 * expr164) + (expr1 * expr1 *
    expr167) + (expr1 * expr13 * expr170) + (expr13 * expr13 * expr171) + (expr1 * expr13 * expr172) + (expr1 * expr1 *
    expr175) + (expr13 * expr1 * expr176) + (expr1 * expr1 * expr177));
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * expr161) + (expr1 * expr1 * expr3 * expr167) +
    (expr1 * expr13 * expr4 * expr170) + (expr1 * expr13 * expr3 * expr172) + (expr1 * expr1 * expr4 * expr175) + (expr1
    * expr1 * expr3 * expr177));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * 0.4 * expr161) + (expr13 * expr1 * -0.5 * expr164) +
    (expr1 * expr1 * 0.4 * expr167) + (expr1 * expr13 * 0.4 * expr170) + (expr13 * expr13 * -0.5 * expr171) + (expr1 *
    expr13 * 0.4 * expr172) + (expr1 * expr1 * 0.4 * expr175) + (expr13 * expr1 * -0.5 * expr176) + (expr1 * expr1 * 0.4
    * expr177));
  volume_integral->dg_volume_integral_Bz_6 = ((expr1 * expr1 * expr112 * expr161) + (expr13 * expr1 * expr112 * expr164)
    + (expr1 * expr1 * expr112 * expr167) + (expr1 * expr1 * expr111 * expr175) + (expr13 * expr1 * expr111 * expr176) +
    (expr1 * expr1 * expr111 * expr177));
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * expr178 * expr161) + (expr1 * expr1 * expr179 * expr167)
    + (expr1 * expr1 * expr180 * expr175) + (expr1 * expr1 * expr181 * expr177));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr182 * expr161) + (expr13 * expr1 * expr183 * expr164)
    + (expr1 * expr1 * expr182 * expr167) + (expr1 * expr1 * expr184 * expr175) + (expr13 * expr1 * expr185 * expr176) +
    (expr1 * expr1 * expr184 * expr177));
}

static inline maxwell_2d_p2_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  maxwell_2d_p2_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = maxwell_2d_p2_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = maxwell_2d_p2_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
maxwell_2d_p2_modal_dg_evaluate_reference(const double xi, const double eta, const maxwell_2d_p2_modal_dg_state *dg_state,
    maxwell_2d_state *U_eval)
{
  maxwell_2d_p2_modal_dg_basis x_basis;
  maxwell_2d_p2_modal_dg_x_basis(xi, &x_basis);
  maxwell_2d_p2_modal_dg_basis y_basis;
  maxwell_2d_p2_modal_dg_y_basis(eta, &y_basis);

  U_eval->Ex = 
    (dg_state->dg_state_Ex_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Ex_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Ex_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Ey = 
    (dg_state->dg_state_Ey_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ey_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ey_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Ey_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ey_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ey_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Ey_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ey_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ey_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Ez = 
    (dg_state->dg_state_Ez_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ez_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ez_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Ez_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ez_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ez_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Ez_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ez_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ez_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bx_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_By_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_By_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bz_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);
}

static inline void
maxwell_2d_p2_modal_dg_evaluate(const maxwell_2d_coordinates *C_L, const maxwell_2d_coordinates *C,
  const maxwell_2d_coordinates *C_R, const maxwell_2d_p2_modal_dg_state *dg_state,
  maxwell_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  maxwell_2d_p2_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
}

typedef struct {
  double stage_Ex;
  double stage_Ey;
  double stage_Ez;
  double stage_Bx;
  double stage_By;
  double stage_Bz;
} maxwell_2d_ssp_rk3_stage;

typedef struct {
  maxwell_2d_ssp_rk3_stage stage1;
  maxwell_2d_ssp_rk3_stage stage2;
  maxwell_2d_ssp_rk3_stage stage3;
} maxwell_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const maxwell_2d_coordinates *C0, const maxwell_2d_coordinates *C1,
    const maxwell_2d_coordinates *C2, const maxwell_2d_state *U0, const maxwell_2d_state *U1,
    const maxwell_2d_state *U2, const maxwell_2d_state *U0_RHS, const maxwell_2d_state *U1_RHS,
    const maxwell_2d_state *U2_RHS, const maxwell_2d_parameters *P, const double dt,
    maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const maxwell_2d_coordinates *C0, const maxwell_2d_coordinates *C1,
    const maxwell_2d_coordinates *C2, const maxwell_2d_state *U0, const maxwell_2d_state *U1,
    const maxwell_2d_state *U2, const maxwell_2d_state *U0_RHS, const maxwell_2d_state *U1_RHS,
    const maxwell_2d_state *U2_RHS, const maxwell_2d_parameters *P, const double dt,
    maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const maxwell_2d_coordinates *C0, const maxwell_2d_coordinates *C1,
    const maxwell_2d_coordinates *C2, const maxwell_2d_state *U0, const maxwell_2d_state *U1,
    const maxwell_2d_state *U2, const maxwell_2d_state *U0_RHS, const maxwell_2d_state *U1_RHS,
    const maxwell_2d_state *U2_RHS, const maxwell_2d_parameters *P, const double dt,
    maxwell_2d_ssp_rk3_stage_family *stage_family);
} maxwell_2d_ssp_rk3_stages_2D;

static inline void
maxwell_2d_ssp_rk3_x_stage_family(const maxwell_2d_coordinates *C0, const maxwell_2d_coordinates *C1,
  const maxwell_2d_coordinates *C2, const maxwell_2d_state *U0, const maxwell_2d_state *U1,
  const maxwell_2d_state *U2, const maxwell_2d_state *U0_RHS, const maxwell_2d_state *U1_RHS,
  const maxwell_2d_state *U2_RHS, const maxwell_2d_parameters *P, const double dt,
  maxwell_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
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
maxwell_2d_ssp_rk3_y_stage_family(const maxwell_2d_coordinates *C0, const maxwell_2d_coordinates *C1,
  const maxwell_2d_coordinates *C2, const maxwell_2d_state *U0, const maxwell_2d_state *U1,
  const maxwell_2d_state *U2, const maxwell_2d_state *U0_RHS, const maxwell_2d_state *U1_RHS,
  const maxwell_2d_state *U2_RHS, const maxwell_2d_parameters *P, const double dt,
  maxwell_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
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
maxwell_2d_ssp_rk3_source_stage_family(const maxwell_2d_coordinates *C0, const maxwell_2d_coordinates *C1,
  const maxwell_2d_coordinates *C2, const maxwell_2d_state *U0, const maxwell_2d_state *U1,
  const maxwell_2d_state *U2, const maxwell_2d_state *U0_RHS, const maxwell_2d_state *U1_RHS,
  const maxwell_2d_state *U2_RHS, const maxwell_2d_parameters *P, const double dt,
  maxwell_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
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

static inline maxwell_2d_ssp_rk3_stages_2D
create_stages()
{
  maxwell_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = maxwell_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = maxwell_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = maxwell_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
maxwell_2d_ssp_rk3_x_stages_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_state *U_RHS, const maxwell_2d_parameters *P)
{
  maxwell_2d_ssp_rk3_stage_family stage_family;
  maxwell_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
maxwell_2d_ssp_rk3_y_stages_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_state *U_RHS, const maxwell_2d_parameters *P)
{
  maxwell_2d_ssp_rk3_stage_family stage_family;
  maxwell_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
maxwell_2d_ssp_rk3_source_stages_consistent(const maxwell_2d_coordinates *C, const maxwell_2d_state *U,
  const maxwell_2d_state *U_RHS, const maxwell_2d_parameters *P)
{
  maxwell_2d_ssp_rk3_stage_family stage_family;
  maxwell_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
                    