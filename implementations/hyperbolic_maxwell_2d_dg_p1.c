
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} hyperbolic_maxwell_2d_coordinates;

typedef struct {
  double Ex;
  double Ey;
  double Ez;
  double Bx;
  double By;
  double Bz;
  double phi;
  double psi;
} hyperbolic_maxwell_2d_state;

static inline bool
hyperbolic_maxwell_2d_state_valid(const hyperbolic_maxwell_2d_state *U)
{
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  
  return true;
}

typedef struct {
  double c;
  double chi;
  double gamma;
} hyperbolic_maxwell_2d_parameters;

static inline bool
hyperbolic_maxwell_2d_parameters_valid(const hyperbolic_maxwell_2d_parameters *P)
{
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  return (c > 0.0 && chi >= 0.0 && gamma >= 0.0 && chi <= c && gamma <= c);
}

typedef struct {
  double flux_Ex;
  double flux_Ey;
  double flux_Ez;
  double flux_Bx;
  double flux_By;
  double flux_Bz;
  double flux_phi;
  double flux_psi;
} hyperbolic_maxwell_2d_flux;

typedef struct {
  void (*x_flux)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_flux *flux);
  void (*y_flux)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_flux *flux);
} hyperbolic_maxwell_2d_fluxes_2D;

static inline void
hyperbolic_maxwell_2d_x_flux(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  double expr1 = (c * c);
  double expr2 = (expr1 * (chi * phi));
  double expr3 = (expr1 * Bz);
  double expr4 = (gamma * psi);

  flux->flux_Ex = expr2;
  flux->flux_Ey = expr3;
  flux->flux_Ez = -((expr1 * By));
  flux->flux_Bx = expr4;
  flux->flux_By = -(Ez);
  flux->flux_Bz = Ey;
  flux->flux_phi = (chi * Ex);
  flux->flux_psi = (expr1 * (gamma * Bx));
}

static inline void
hyperbolic_maxwell_2d_y_flux(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  double expr1 = (c * c);
  double expr2 = (expr1 * (chi * phi));
  double expr3 = (expr1 * Bz);
  double expr4 = (gamma * psi);

  flux->flux_Ex = -(expr3);
  flux->flux_Ey = expr2;
  flux->flux_Ez = (expr1 * Bx);
  flux->flux_Bx = Ez;
  flux->flux_By = expr4;
  flux->flux_Bz = -(Ex);
  flux->flux_phi = (chi * Ey);
  flux->flux_psi = (expr1 * (gamma * By));
}

static inline hyperbolic_maxwell_2d_fluxes_2D
create_fluxes()
{
  hyperbolic_maxwell_2d_fluxes_2D fluxes;

  fluxes.x_flux = hyperbolic_maxwell_2d_x_flux;
  fluxes.y_flux = hyperbolic_maxwell_2d_y_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
  double mu7;
  double mu8;
} hyperbolic_maxwell_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_wavespeed *wavespeed);
} hyperbolic_maxwell_2d_wavespeed_estimate_2D;

static inline void
hyperbolic_maxwell_2d_x_wavespeed(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  double expr1 = (c * gamma);
  double expr2 = -(expr1);
  double expr3 = (c * chi);
  double expr4 = -(expr3);
  double expr5 = -(c);

  wavespeed->mu1 = expr2;
  wavespeed->mu2 = expr1;
  wavespeed->mu3 = expr4;
  wavespeed->mu4 = expr3;
  wavespeed->mu5 = expr5;
  wavespeed->mu6 = expr5;
  wavespeed->mu7 = c;
  wavespeed->mu8 = c;
}

static inline void
hyperbolic_maxwell_2d_y_wavespeed(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  double expr1 = (c * gamma);
  double expr2 = -(expr1);
  double expr3 = (c * chi);
  double expr4 = -(expr3);
  double expr5 = -(c);

  wavespeed->mu1 = expr2;
  wavespeed->mu2 = expr1;
  wavespeed->mu3 = expr4;
  wavespeed->mu4 = expr3;
  wavespeed->mu5 = expr5;
  wavespeed->mu6 = expr5;
  wavespeed->mu7 = c;
  wavespeed->mu8 = c;
}

static inline hyperbolic_maxwell_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  hyperbolic_maxwell_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = hyperbolic_maxwell_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = hyperbolic_maxwell_2d_y_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double Ex_x;
  double Ey_x;
  double Ez_x;
  double Bx_x;
  double By_x;
  double Bz_x;
  double phi_x;
  double psi_x;
  double Ex_y;
  double Ey_y;
  double Ez_y;
  double Bx_y;
  double By_y;
  double Bz_y;
  double phi_y;
  double psi_y;
} hyperbolic_maxwell_2d_gradient;

typedef struct {
  double diffusive_flux_Ex;
  double diffusive_flux_Ey;
  double diffusive_flux_Ez;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
  double diffusive_flux_phi;
  double diffusive_flux_psi;
} hyperbolic_maxwell_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_gradient *DU, hyperbolic_maxwell_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_gradient *DU, hyperbolic_maxwell_2d_diffusive_flux *flux);
} hyperbolic_maxwell_2d_diffusive_fluxes_2D;

static inline void
hyperbolic_maxwell_2d_x_diffusive_flux(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_gradient *DU, hyperbolic_maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double Ez_x = DU->Ez_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double phi_x = DU->phi_x;
  double psi_x = DU->psi_x;
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double Ez_y = DU->Ez_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double phi_y = DU->phi_y;
  double psi_y = DU->psi_y;



  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_phi = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
}

static inline void
hyperbolic_maxwell_2d_y_diffusive_flux(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_gradient *DU, hyperbolic_maxwell_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;
  double Ex_x = DU->Ex_x;
  double Ey_x = DU->Ey_x;
  double Ez_x = DU->Ez_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double phi_x = DU->phi_x;
  double psi_x = DU->psi_x;
  double Ex_y = DU->Ex_y;
  double Ey_y = DU->Ey_y;
  double Ez_y = DU->Ez_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double phi_y = DU->phi_y;
  double psi_y = DU->psi_y;



  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_phi = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
}

static inline hyperbolic_maxwell_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  hyperbolic_maxwell_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = hyperbolic_maxwell_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = hyperbolic_maxwell_2d_y_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_Ex;
  double source_Ey;
  double source_Ez;
  double source_Bx;
  double source_By;
  double source_Bz;
  double source_phi;
  double source_psi;
} hyperbolic_maxwell_2d_source;

static inline void
hyperbolic_maxwell_2d_source_term(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_source *source)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;


  source->source_Ex = 0.0;
  source->source_Ey = 0.0;
  source->source_Ez = 0.0;
  source->source_Bx = 0.0;
  source->source_By = 0.0;
  source->source_Bz = 0.0;
  source->source_phi = 0.0;
  source->source_psi = 0.0;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
  double mu7;
  double mu8;
} hyperbolic_maxwell_2d_source_speed;

static inline void
hyperbolic_maxwell_2d_source_speed_estimate(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_state *U, hyperbolic_maxwell_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
  source_speed->mu3 = 0.0;
  source_speed->mu4 = 0.0;
  source_speed->mu5 = 0.0;
  source_speed->mu6 = 0.0;
  source_speed->mu7 = 0.0;
  source_speed->mu8 = 0.0;
}

typedef struct {
  double wave_Ex;
  double wave_Ey;
  double wave_Ez;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
  double wave_phi;
  double wave_psi;
} hyperbolic_maxwell_2d_hll_wave;

typedef struct {
  hyperbolic_maxwell_2d_hll_wave wave1;
  hyperbolic_maxwell_2d_hll_wave wave2;
} hyperbolic_maxwell_2d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
    const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
    const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_wave_family *wave_family);
  void (*y_wave_family)(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
    const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
    const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_wave_family *wave_family);
} hyperbolic_maxwell_2d_hll_waves_2D;

static inline void
hyperbolic_maxwell_2d_hll_x_wave_family(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_wave_family *wave_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = (Ex_R - Ex_L);
  double expr2 = (0.5 * expr1);
  double expr3 = fabs(c);
  double expr4 = -(expr3);
  double expr5 = (expr4 + expr3);
  double expr6 = (0.5 * (expr5 * expr1));
  double expr7 = (c * c);
  double expr8 = ((expr7 * (chi * phi_R)) - (expr7 * (chi * phi_L)));
  double expr9 = (expr3 - expr4);
  double expr10 = ((expr6 - expr8) / expr9);
  double expr11 = (Ey_R - Ey_L);
  double expr12 = (0.5 * expr11);
  double expr13 = (0.5 * (expr5 * expr11));
  double expr14 = (expr7 * Bz_R);
  double expr15 = (expr7 * Bz_L);
  double expr16 = ((expr13 - (expr14 - expr15)) / expr9);
  double expr17 = (Ez_R - Ez_L);
  double expr18 = (0.5 * expr17);
  double expr19 = (0.5 * (expr5 * expr17));
  double expr20 = ((expr19 - (-((expr7 * By_R)) - -((expr7 * By_L)))) / expr9);
  double expr21 = (Bx_R - Bx_L);
  double expr22 = (0.5 * expr21);
  double expr23 = (0.5 * (expr5 * expr21));
  double expr24 = ((gamma * psi_R) - (gamma * psi_L));
  double expr25 = ((expr23 - expr24) / expr9);
  double expr26 = (By_R - By_L);
  double expr27 = (0.5 * expr26);
  double expr28 = (0.5 * (expr5 * expr26));
  double expr29 = ((expr28 - (-(Ez_R) - -(Ez_L))) / expr9);
  double expr30 = (Bz_R - Bz_L);
  double expr31 = (0.5 * expr30);
  double expr32 = (0.5 * (expr5 * expr30));
  double expr33 = ((expr32 - expr11) / expr9);
  double expr34 = (phi_R - phi_L);
  double expr35 = (0.5 * expr34);
  double expr36 = (0.5 * (expr5 * expr34));
  double expr37 = ((expr36 - ((chi * Ex_R) - (chi * Ex_L))) / expr9);
  double expr38 = (psi_R - psi_L);
  double expr39 = (0.5 * expr38);
  double expr40 = (0.5 * (expr5 * expr38));
  double expr41 = ((expr40 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9);
  double expr42 = ((expr6 - (-(expr14) - -(expr15))) / expr9);
  double expr43 = ((expr13 - expr8) / expr9);
  double expr44 = ((expr19 - ((expr7 * Bx_R) - (expr7 * Bx_L))) / expr9);
  double expr45 = ((expr23 - expr17) / expr9);
  double expr46 = ((expr28 - expr24) / expr9);
  double expr47 = ((expr32 - (-(Ex_R) - -(Ex_L))) / expr9);
  double expr48 = ((expr36 - ((chi * Ey_R) - (chi * Ey_L))) / expr9);
  double expr49 = ((expr40 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9);

  wave_family->wave1.wave_Ex = (expr2 + expr10);
  wave_family->wave1.wave_Ey = (expr12 + expr16);
  wave_family->wave1.wave_Ez = (expr18 + expr20);
  wave_family->wave1.wave_Bx = (expr22 + expr25);
  wave_family->wave1.wave_By = (expr27 + expr29);
  wave_family->wave1.wave_Bz = (expr31 + expr33);
  wave_family->wave1.wave_phi = (expr35 + expr37);
  wave_family->wave1.wave_psi = (expr39 + expr41);

  wave_family->wave2.wave_Ex = (expr2 - expr10);
  wave_family->wave2.wave_Ey = (expr12 - expr16);
  wave_family->wave2.wave_Ez = (expr18 - expr20);
  wave_family->wave2.wave_Bx = (expr22 - expr25);
  wave_family->wave2.wave_By = (expr27 - expr29);
  wave_family->wave2.wave_Bz = (expr31 - expr33);
  wave_family->wave2.wave_phi = (expr35 - expr37);
  wave_family->wave2.wave_psi = (expr39 - expr41);
}

static inline void
hyperbolic_maxwell_2d_hll_y_wave_family(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_wave_family *wave_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = (Ex_R - Ex_L);
  double expr2 = (0.5 * expr1);
  double expr3 = fabs(c);
  double expr4 = -(expr3);
  double expr5 = (expr4 + expr3);
  double expr6 = (0.5 * (expr5 * expr1));
  double expr7 = (c * c);
  double expr8 = ((expr7 * (chi * phi_R)) - (expr7 * (chi * phi_L)));
  double expr9 = (expr3 - expr4);
  double expr10 = ((expr6 - expr8) / expr9);
  double expr11 = (Ey_R - Ey_L);
  double expr12 = (0.5 * expr11);
  double expr13 = (0.5 * (expr5 * expr11));
  double expr14 = (expr7 * Bz_R);
  double expr15 = (expr7 * Bz_L);
  double expr16 = ((expr13 - (expr14 - expr15)) / expr9);
  double expr17 = (Ez_R - Ez_L);
  double expr18 = (0.5 * expr17);
  double expr19 = (0.5 * (expr5 * expr17));
  double expr20 = ((expr19 - (-((expr7 * By_R)) - -((expr7 * By_L)))) / expr9);
  double expr21 = (Bx_R - Bx_L);
  double expr22 = (0.5 * expr21);
  double expr23 = (0.5 * (expr5 * expr21));
  double expr24 = ((gamma * psi_R) - (gamma * psi_L));
  double expr25 = ((expr23 - expr24) / expr9);
  double expr26 = (By_R - By_L);
  double expr27 = (0.5 * expr26);
  double expr28 = (0.5 * (expr5 * expr26));
  double expr29 = ((expr28 - (-(Ez_R) - -(Ez_L))) / expr9);
  double expr30 = (Bz_R - Bz_L);
  double expr31 = (0.5 * expr30);
  double expr32 = (0.5 * (expr5 * expr30));
  double expr33 = ((expr32 - expr11) / expr9);
  double expr34 = (phi_R - phi_L);
  double expr35 = (0.5 * expr34);
  double expr36 = (0.5 * (expr5 * expr34));
  double expr37 = ((expr36 - ((chi * Ex_R) - (chi * Ex_L))) / expr9);
  double expr38 = (psi_R - psi_L);
  double expr39 = (0.5 * expr38);
  double expr40 = (0.5 * (expr5 * expr38));
  double expr41 = ((expr40 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9);
  double expr42 = ((expr6 - (-(expr14) - -(expr15))) / expr9);
  double expr43 = ((expr13 - expr8) / expr9);
  double expr44 = ((expr19 - ((expr7 * Bx_R) - (expr7 * Bx_L))) / expr9);
  double expr45 = ((expr23 - expr17) / expr9);
  double expr46 = ((expr28 - expr24) / expr9);
  double expr47 = ((expr32 - (-(Ex_R) - -(Ex_L))) / expr9);
  double expr48 = ((expr36 - ((chi * Ey_R) - (chi * Ey_L))) / expr9);
  double expr49 = ((expr40 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9);

  wave_family->wave1.wave_Ex = (expr2 + expr42);
  wave_family->wave1.wave_Ey = (expr12 + expr43);
  wave_family->wave1.wave_Ez = (expr18 + expr44);
  wave_family->wave1.wave_Bx = (expr22 + expr45);
  wave_family->wave1.wave_By = (expr27 + expr46);
  wave_family->wave1.wave_Bz = (expr31 + expr47);
  wave_family->wave1.wave_phi = (expr35 + expr48);
  wave_family->wave1.wave_psi = (expr39 + expr49);

  wave_family->wave2.wave_Ex = (expr2 - expr42);
  wave_family->wave2.wave_Ey = (expr12 - expr43);
  wave_family->wave2.wave_Ez = (expr18 - expr44);
  wave_family->wave2.wave_Bx = (expr22 - expr45);
  wave_family->wave2.wave_By = (expr27 - expr46);
  wave_family->wave2.wave_Bz = (expr31 - expr47);
  wave_family->wave2.wave_phi = (expr35 - expr48);
  wave_family->wave2.wave_psi = (expr39 - expr49);
}

static inline hyperbolic_maxwell_2d_hll_waves_2D
create_waves()
{
  hyperbolic_maxwell_2d_hll_waves_2D waves;

  waves.x_wave_family = hyperbolic_maxwell_2d_hll_x_wave_family;
  waves.y_wave_family = hyperbolic_maxwell_2d_hll_y_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_maxwell_2d_hll_x_waves_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
  double phi_wave1 = wave_family.wave1.wave_phi;
  double phi_wave2 = wave_family.wave2.wave_phi;
  double psi_wave1 = wave_family.wave1.wave_psi;
  double psi_wave2 = wave_family.wave2.wave_psi;

  return ((fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8) &&
    (fabs(Ez_wave1) < 1.0e-8) && (fabs(Ez_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(phi_wave1) < 1.0e-8) && (fabs(phi_wave2) < 1.0e-8) &&
    (fabs(psi_wave1) < 1.0e-8) && (fabs(psi_wave2) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_hll_y_waves_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
  double phi_wave1 = wave_family.wave1.wave_phi;
  double phi_wave2 = wave_family.wave2.wave_phi;
  double psi_wave1 = wave_family.wave1.wave_psi;
  double psi_wave2 = wave_family.wave2.wave_psi;

  return ((fabs(Ex_wave1) < 1.0e-8) && (fabs(Ex_wave2) < 1.0e-8) &&
    (fabs(Ey_wave1) < 1.0e-8) && (fabs(Ey_wave2) < 1.0e-8) &&
    (fabs(Ez_wave1) < 1.0e-8) && (fabs(Ez_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(phi_wave1) < 1.0e-8) && (fabs(phi_wave2) < 1.0e-8) &&
    (fabs(psi_wave1) < 1.0e-8) && (fabs(psi_wave2) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_hll_x_waves_valid(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R, const hyperbolic_maxwell_2d_parameters *P)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;

  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;
  double Ez_jump = Ez_R - Ez_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double phi_jump = phi_R - phi_L;
  double psi_jump = psi_R - psi_L;

  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;
  double Ez_wave_sum = wave_family.wave1.wave_Ez + wave_family.wave2.wave_Ez;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double phi_wave_sum = wave_family.wave1.wave_phi + wave_family.wave2.wave_phi;
  double psi_wave_sum = wave_family.wave1.wave_psi + wave_family.wave2.wave_psi;

  return (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum) < 1.0e-8) && (fabs(Ez_jump -
    Ez_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) && (fabs(By_jump - By_wave_sum) < 1.0e-8) &&
    (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(phi_jump - phi_wave_sum) < 1.0e-8) && (fabs(psi_jump - psi_wave_sum)
    < 1.0e-8);
}

static inline bool
hyperbolic_maxwell_2d_hll_y_waves_valid(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R, const hyperbolic_maxwell_2d_parameters *P)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;

  double Ex_jump = Ex_R - Ex_L;
  double Ey_jump = Ey_R - Ey_L;
  double Ez_jump = Ez_R - Ez_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double phi_jump = phi_R - phi_L;
  double psi_jump = psi_R - psi_L;

  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double Ex_wave_sum = wave_family.wave1.wave_Ex + wave_family.wave2.wave_Ex;
  double Ey_wave_sum = wave_family.wave1.wave_Ey + wave_family.wave2.wave_Ey;
  double Ez_wave_sum = wave_family.wave1.wave_Ez + wave_family.wave2.wave_Ez;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double phi_wave_sum = wave_family.wave1.wave_phi + wave_family.wave2.wave_phi;
  double psi_wave_sum = wave_family.wave1.wave_psi + wave_family.wave2.wave_psi;

  return (fabs(Ex_jump - Ex_wave_sum) < 1.0e-8) && (fabs(Ey_jump - Ey_wave_sum) < 1.0e-8) && (fabs(Ez_jump -
    Ez_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) && (fabs(By_jump - By_wave_sum) < 1.0e-8) &&
    (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(phi_jump - phi_wave_sum) < 1.0e-8) && (fabs(psi_jump - psi_wave_sum)
    < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} hyperbolic_maxwell_2d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
    const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
    const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_speed_family *speed_family);
  void (*y_speed_family)(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
    const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
    const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_speed_family *speed_family);
} hyperbolic_maxwell_2d_hll_speeds_2D;

static inline void
hyperbolic_maxwell_2d_hll_x_speed_family(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_speed_family *speed_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = fabs(c);
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline void
hyperbolic_maxwell_2d_hll_y_speed_family(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_speed_family *speed_family)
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
  double phi_L = U_L->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  double expr1 = fabs(c);
  double expr2 = -(expr1);

  speed_family->speed1 = expr2;
  speed_family->speed2 = expr1;
}

static inline hyperbolic_maxwell_2d_hll_speeds_2D
create_speeds()
{
  hyperbolic_maxwell_2d_hll_speeds_2D speeds;

  speeds.x_speed_family = hyperbolic_maxwell_2d_hll_x_speed_family;
  speeds.y_speed_family = hyperbolic_maxwell_2d_hll_y_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_Ex;
  double fluctuation_Ey;
  double fluctuation_Ez;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
  double fluctuation_phi;
  double fluctuation_psi;
} hyperbolic_maxwell_2d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
    const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
    const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
    const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
    const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_fluctuation *fluctuation);
} hyperbolic_maxwell_2d_hll_fluctuations_2D;

static inline void
hyperbolic_maxwell_2d_hll_x_left_fluctuation(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_2d_hll_speed_family speed_family;
  hyperbolic_maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  left_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmin(speed_family.speed2, 0.0));
}

static inline void
hyperbolic_maxwell_2d_hll_y_left_fluctuation(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_2d_hll_speed_family speed_family;
  hyperbolic_maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  left_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmin(speed_family.speed2, 0.0));
}

static inline void
hyperbolic_maxwell_2d_hll_x_right_fluctuation(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_2d_hll_speed_family speed_family;
  hyperbolic_maxwell_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  right_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmax(speed_family.speed2, 0.0));
}

static inline void
hyperbolic_maxwell_2d_hll_y_right_fluctuation(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R,
  const hyperbolic_maxwell_2d_parameters *P, hyperbolic_maxwell_2d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_maxwell_2d_hll_wave_family wave_family;
  hyperbolic_maxwell_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_2d_hll_speed_family speed_family;
  hyperbolic_maxwell_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  right_fluctuation->fluctuation_phi = 
    (wave_family.wave1.wave_phi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_phi * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmax(speed_family.speed2, 0.0));
}

static inline hyperbolic_maxwell_2d_hll_fluctuations_2D
create_left_fluctuations()
{
  hyperbolic_maxwell_2d_hll_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_maxwell_2d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = hyperbolic_maxwell_2d_hll_y_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_maxwell_2d_hll_fluctuations_2D
create_right_fluctuations()
{
  hyperbolic_maxwell_2d_hll_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_maxwell_2d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = hyperbolic_maxwell_2d_hll_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_maxwell_2d_hll_x_left_fluctuations_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_2d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;
  double Ez_left_fluctuation = left_fluctuation.fluctuation_Ez;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double phi_left_fluctuation = left_fluctuation.fluctuation_phi;
  double psi_left_fluctuation = left_fluctuation.fluctuation_psi;

  return ((fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) < 1.0e-8) && (fabs(Ez_left_fluctuation) <
    1.0e-8) && (fabs(Bx_left_fluctuation) < 1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) &&
    (fabs(Bz_left_fluctuation) < 1.0e-8) && (fabs(phi_left_fluctuation) < 1.0e-8) && (fabs(psi_left_fluctuation) <
    1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_hll_y_left_fluctuations_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_2d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double Ex_left_fluctuation = left_fluctuation.fluctuation_Ex;
  double Ey_left_fluctuation = left_fluctuation.fluctuation_Ey;
  double Ez_left_fluctuation = left_fluctuation.fluctuation_Ez;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double phi_left_fluctuation = left_fluctuation.fluctuation_phi;
  double psi_left_fluctuation = left_fluctuation.fluctuation_psi;

  return ((fabs(Ex_left_fluctuation) < 1.0e-8) && (fabs(Ey_left_fluctuation) < 1.0e-8) && (fabs(Ez_left_fluctuation) <
    1.0e-8) && (fabs(Bx_left_fluctuation) < 1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) &&
    (fabs(Bz_left_fluctuation) < 1.0e-8) && (fabs(phi_left_fluctuation) < 1.0e-8) && (fabs(psi_left_fluctuation) <
    1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_hll_x_right_fluctuations_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_2d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;
  double Ez_right_fluctuation = right_fluctuation.fluctuation_Ez;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double phi_right_fluctuation = right_fluctuation.fluctuation_phi;
  double psi_right_fluctuation = right_fluctuation.fluctuation_psi;

  return ((fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) < 1.0e-8) && (fabs(Ez_right_fluctuation)
    < 1.0e-8) && (fabs(Bx_right_fluctuation) < 1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) &&
    (fabs(Bz_right_fluctuation) < 1.0e-8) && (fabs(phi_right_fluctuation) < 1.0e-8) && (fabs(psi_right_fluctuation) <
    1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_hll_y_right_fluctuations_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_2d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double Ex_right_fluctuation = right_fluctuation.fluctuation_Ex;
  double Ey_right_fluctuation = right_fluctuation.fluctuation_Ey;
  double Ez_right_fluctuation = right_fluctuation.fluctuation_Ez;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double phi_right_fluctuation = right_fluctuation.fluctuation_phi;
  double psi_right_fluctuation = right_fluctuation.fluctuation_psi;

  return ((fabs(Ex_right_fluctuation) < 1.0e-8) && (fabs(Ey_right_fluctuation) < 1.0e-8) && (fabs(Ez_right_fluctuation)
    < 1.0e-8) && (fabs(Bx_right_fluctuation) < 1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) &&
    (fabs(Bz_right_fluctuation) < 1.0e-8) && (fabs(phi_right_fluctuation) < 1.0e-8) && (fabs(psi_right_fluctuation) <
    1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_hll_x_fluctuations_valid(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R, const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_flux left_flux;
  hyperbolic_maxwell_2d_x_flux(C_L, P, U_L, &left_flux);

  hyperbolic_maxwell_2d_flux right_flux;
  hyperbolic_maxwell_2d_x_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_2d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_2d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;
  double Ez_fluctuation_sum = left_fluctuation.fluctuation_Ez + right_fluctuation.fluctuation_Ez;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double phi_fluctuation_sum = left_fluctuation.fluctuation_phi + right_fluctuation.fluctuation_phi;
  double psi_fluctuation_sum = left_fluctuation.fluctuation_psi + right_fluctuation.fluctuation_psi;

  return (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) && (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ez_flux_jump - Ez_fluctuation_sum) < 1.0e-8) && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) &&
    (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) && (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) &&
    (fabs(phi_flux_jump - phi_fluctuation_sum) < 1.0e-8) && (fabs(psi_flux_jump - psi_fluctuation_sum) < 1.0e-8);
}

static inline bool
hyperbolic_maxwell_2d_hll_y_fluctuations_valid(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C_R,
  const hyperbolic_maxwell_2d_state *U_L, const hyperbolic_maxwell_2d_state *U_R, const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_flux left_flux;
  hyperbolic_maxwell_2d_y_flux(C_L, P, U_L, &left_flux);

  hyperbolic_maxwell_2d_flux right_flux;
  hyperbolic_maxwell_2d_y_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_maxwell_2d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_2d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_maxwell_2d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_2d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double Ex_fluctuation_sum = left_fluctuation.fluctuation_Ex + right_fluctuation.fluctuation_Ex;
  double Ey_fluctuation_sum = left_fluctuation.fluctuation_Ey + right_fluctuation.fluctuation_Ey;
  double Ez_fluctuation_sum = left_fluctuation.fluctuation_Ez + right_fluctuation.fluctuation_Ez;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double phi_fluctuation_sum = left_fluctuation.fluctuation_phi + right_fluctuation.fluctuation_phi;
  double psi_fluctuation_sum = left_fluctuation.fluctuation_psi + right_fluctuation.fluctuation_psi;

  return (fabs(Ex_flux_jump - Ex_fluctuation_sum) < 1.0e-8) && (fabs(Ey_flux_jump - Ey_fluctuation_sum) < 1.0e-8) &&
    (fabs(Ez_flux_jump - Ez_fluctuation_sum) < 1.0e-8) && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) &&
    (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) && (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) &&
    (fabs(phi_flux_jump - phi_fluctuation_sum) < 1.0e-8) && (fabs(psi_flux_jump - psi_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_Ex_0;
  double dg_state_Ex_1;
  double dg_state_Ex_2;
  double dg_state_Ex_3;
  double dg_state_Ey_0;
  double dg_state_Ey_1;
  double dg_state_Ey_2;
  double dg_state_Ey_3;
  double dg_state_Ez_0;
  double dg_state_Ez_1;
  double dg_state_Ez_2;
  double dg_state_Ez_3;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_Bx_3;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_By_3;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_Bz_3;
  double dg_state_phi_0;
  double dg_state_phi_1;
  double dg_state_phi_2;
  double dg_state_phi_3;
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
  double dg_state_psi_3;
} hyperbolic_maxwell_2d_p1_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
} hyperbolic_maxwell_2d_p1_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, hyperbolic_maxwell_2d_p1_modal_dg_basis *basis);
  void (*y_basis)(const double eta, hyperbolic_maxwell_2d_p1_modal_dg_basis *basis);
} hyperbolic_maxwell_2d_p1_modal_dg_basis_2D;

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_x_basis(const double xi, hyperbolic_maxwell_2d_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_y_basis(const double eta, hyperbolic_maxwell_2d_p1_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
}

static inline hyperbolic_maxwell_2d_p1_modal_dg_basis_2D
create_basis()
{
  hyperbolic_maxwell_2d_p1_modal_dg_basis_2D basis;

  basis.x_basis = hyperbolic_maxwell_2d_p1_modal_dg_x_basis;
  basis.y_basis = hyperbolic_maxwell_2d_p1_modal_dg_y_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_Ex;
  double dg_reconstruction_Ey;
  double dg_reconstruction_Ez;
  double dg_reconstruction_Bx;
  double dg_reconstruction_By;
  double dg_reconstruction_Bz;
  double dg_reconstruction_phi;
  double dg_reconstruction_psi;
} hyperbolic_maxwell_2d_p1_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p1_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p1_modal_dg_reconstruction *dg_reconstruction);
} hyperbolic_maxwell_2d_p1_modal_dg_reconstruction_2D;

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_x_left_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  left_reconstruction->dg_reconstruction_Ex = ((Ex_0 - Ex_1) + (eta * (Ex_2 - Ex_3)));
  left_reconstruction->dg_reconstruction_Ey = ((Ey_0 - Ey_1) + (eta * (Ey_2 - Ey_3)));
  left_reconstruction->dg_reconstruction_Ez = ((Ez_0 - Ez_1) + (eta * (Ez_2 - Ez_3)));
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_1) + (eta * (Bx_2 - Bx_3)));
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_1) + (eta * (By_2 - By_3)));
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_1) + (eta * (Bz_2 - Bz_3)));
  left_reconstruction->dg_reconstruction_phi = ((phi_0 - phi_1) + (eta * (phi_2 - phi_3)));
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_1) + (eta * (psi_2 - psi_3)));
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_y_left_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p1_modal_dg_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  left_reconstruction->dg_reconstruction_Ex = ((Ex_0 - Ex_2) + (xi * (Ex_1 - Ex_3)));
  left_reconstruction->dg_reconstruction_Ey = ((Ey_0 - Ey_2) + (xi * (Ey_1 - Ey_3)));
  left_reconstruction->dg_reconstruction_Ez = ((Ez_0 - Ez_2) + (xi * (Ez_1 - Ez_3)));
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_2) + (xi * (Bx_1 - Bx_3)));
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_2) + (xi * (By_1 - By_3)));
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_2) + (xi * (Bz_1 - Bz_3)));
  left_reconstruction->dg_reconstruction_phi = ((phi_0 - phi_2) + (xi * (phi_1 - phi_3)));
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_2) + (xi * (psi_1 - psi_3)));
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_x_right_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  right_reconstruction->dg_reconstruction_Ex = ((Ex_0 + Ex_1) + (eta * (Ex_2 + Ex_3)));
  right_reconstruction->dg_reconstruction_Ey = ((Ey_0 + Ey_1) + (eta * (Ey_2 + Ey_3)));
  right_reconstruction->dg_reconstruction_Ez = ((Ez_0 + Ez_1) + (eta * (Ez_2 + Ez_3)));
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_1) + (eta * (Bx_2 + Bx_3)));
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_1) + (eta * (By_2 + By_3)));
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_1) + (eta * (Bz_2 + Bz_3)));
  right_reconstruction->dg_reconstruction_phi = ((phi_0 + phi_1) + (eta * (phi_2 + phi_3)));
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_1) + (eta * (psi_2 + psi_3)));
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_y_right_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p1_modal_dg_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  right_reconstruction->dg_reconstruction_Ex = ((Ex_0 + Ex_2) + (xi * (Ex_1 + Ex_3)));
  right_reconstruction->dg_reconstruction_Ey = ((Ey_0 + Ey_2) + (xi * (Ey_1 + Ey_3)));
  right_reconstruction->dg_reconstruction_Ez = ((Ez_0 + Ez_2) + (xi * (Ez_1 + Ez_3)));
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_2) + (xi * (Bx_1 + Bx_3)));
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_2) + (xi * (By_1 + By_3)));
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_2) + (xi * (Bz_1 + Bz_3)));
  right_reconstruction->dg_reconstruction_phi = ((phi_0 + phi_2) + (xi * (phi_1 + phi_3)));
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_2) + (xi * (psi_1 + psi_3)));
}

static inline hyperbolic_maxwell_2d_p1_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  hyperbolic_maxwell_2d_p1_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = hyperbolic_maxwell_2d_p1_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = hyperbolic_maxwell_2d_p1_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_maxwell_2d_p1_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  hyperbolic_maxwell_2d_p1_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = hyperbolic_maxwell_2d_p1_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = hyperbolic_maxwell_2d_p1_modal_dg_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_Ex_0;
  double dg_volume_integral_Ex_1;
  double dg_volume_integral_Ex_2;
  double dg_volume_integral_Ex_3;
  double dg_volume_integral_Ey_0;
  double dg_volume_integral_Ey_1;
  double dg_volume_integral_Ey_2;
  double dg_volume_integral_Ey_3;
  double dg_volume_integral_Ez_0;
  double dg_volume_integral_Ez_1;
  double dg_volume_integral_Ez_2;
  double dg_volume_integral_Ez_3;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_Bx_3;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_By_3;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_Bz_3;
  double dg_volume_integral_phi_0;
  double dg_volume_integral_phi_1;
  double dg_volume_integral_phi_2;
  double dg_volume_integral_phi_3;
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
  double dg_volume_integral_psi_3;
} hyperbolic_maxwell_2d_p1_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p1_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p1_modal_dg_volume_integral *volume_integral);
} hyperbolic_maxwell_2d_p1_modal_dg_volume_integrals_2D;

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_x_volume_integral(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double expr1 = (c * c);
  double expr2 = (1.0 / sqrt(3.0));
  double expr3 = (expr2 * phi_1);
  double expr4 = (phi_0 - expr3);
  double expr5 = (expr2 * phi_2);
  double expr6 = (1.0 / 3.0);
  double expr7 = (expr6 * phi_3);
  double expr8 = (expr1 * (chi * ((expr4 - expr5) + expr7)));
  double expr9 = (expr1 * (chi * (((phi_0 - expr5) + expr3) - expr7)));
  double expr10 = (expr8 + expr9);
  double expr11 = (expr1 * (chi * ((expr4 + expr5) - expr7)));
  double expr12 = (expr1 * (chi * (((phi_0 + expr3) + expr5) + expr7)));
  double expr13 = ((expr10 + expr11) + expr12);
  double expr14 = (expr2 * Bz_1);
  double expr15 = (Bz_0 - expr14);
  double expr16 = (expr2 * Bz_2);
  double expr17 = (expr6 * Bz_3);
  double expr18 = (expr1 * ((expr15 - expr16) + expr17));
  double expr19 = (expr1 * (((Bz_0 - expr16) + expr14) - expr17));
  double expr20 = (expr18 + expr19);
  double expr21 = (expr1 * ((expr15 + expr16) - expr17));
  double expr22 = (expr1 * (((Bz_0 + expr14) + expr16) + expr17));
  double expr23 = (expr2 * By_1);
  double expr24 = (By_0 - expr23);
  double expr25 = (expr2 * By_2);
  double expr26 = (expr6 * By_3);
  double expr27 = ((expr24 - expr25) + expr26);
  double expr28 = (((By_0 - expr25) + expr23) - expr26);
  double expr29 = (-((expr1 * expr27)) + -((expr1 * expr28)));
  double expr30 = ((expr24 + expr25) - expr26);
  double expr31 = -((expr1 * expr30));
  double expr32 = (((By_0 + expr23) + expr25) + expr26);
  double expr33 = -((expr1 * expr32));
  double expr34 = (expr2 * psi_1);
  double expr35 = (psi_0 - expr34);
  double expr36 = (expr2 * psi_2);
  double expr37 = (expr6 * psi_3);
  double expr38 = (gamma * ((expr35 - expr36) + expr37));
  double expr39 = (gamma * (((psi_0 - expr36) + expr34) - expr37));
  double expr40 = (expr38 + expr39);
  double expr41 = (gamma * ((expr35 + expr36) - expr37));
  double expr42 = (gamma * (((psi_0 + expr34) + expr36) + expr37));
  double expr43 = ((expr40 + expr41) + expr42);
  double expr44 = (expr2 * Ez_1);
  double expr45 = (Ez_0 - expr44);
  double expr46 = (expr2 * Ez_2);
  double expr47 = (expr6 * Ez_3);
  double expr48 = ((expr45 - expr46) + expr47);
  double expr49 = (((Ez_0 - expr46) + expr44) - expr47);
  double expr50 = (-(expr48) + -(expr49));
  double expr51 = ((expr45 + expr46) - expr47);
  double expr52 = -(expr51);
  double expr53 = (((Ez_0 + expr44) + expr46) + expr47);
  double expr54 = -(expr53);
  double expr55 = (expr2 * Ey_1);
  double expr56 = (Ey_0 - expr55);
  double expr57 = (expr2 * Ey_2);
  double expr58 = (expr6 * Ey_3);
  double expr59 = ((expr56 - expr57) + expr58);
  double expr60 = (((Ey_0 - expr57) + expr55) - expr58);
  double expr61 = (expr59 + expr60);
  double expr62 = ((expr56 + expr57) - expr58);
  double expr63 = (((Ey_0 + expr55) + expr57) + expr58);
  double expr64 = (expr2 * Ex_1);
  double expr65 = (Ex_0 - expr64);
  double expr66 = (expr2 * Ex_2);
  double expr67 = (expr6 * Ex_3);
  double expr68 = ((expr65 - expr66) + expr67);
  double expr69 = (((Ex_0 - expr66) + expr64) - expr67);
  double expr70 = ((chi * expr68) + (chi * expr69));
  double expr71 = ((expr65 + expr66) - expr67);
  double expr72 = (chi * expr71);
  double expr73 = (((Ex_0 + expr64) + expr66) + expr67);
  double expr74 = (chi * expr73);
  double expr75 = (expr2 * Bx_1);
  double expr76 = (Bx_0 - expr75);
  double expr77 = (expr2 * Bx_2);
  double expr78 = (expr6 * Bx_3);
  double expr79 = ((expr76 - expr77) + expr78);
  double expr80 = (((Bx_0 - expr77) + expr75) - expr78);
  double expr81 = ((expr1 * (gamma * expr79)) + (expr1 * (gamma * expr80)));
  double expr82 = ((expr76 + expr77) - expr78);
  double expr83 = (expr1 * (gamma * expr82));
  double expr84 = (((Bx_0 + expr75) + expr77) + expr78);
  double expr85 = (expr1 * (gamma * expr84));
  double expr86 = -(expr18);
  double expr87 = -(expr19);
  double expr88 = -(expr21);
  double expr89 = -(expr22);
  double expr90 = (expr1 * expr79);
  double expr91 = (expr1 * expr80);
  double expr92 = (expr1 * expr82);
  double expr93 = (expr1 * expr84);
  double expr94 = -(expr68);
  double expr95 = -(expr69);
  double expr96 = -(expr71);
  double expr97 = -(expr73);
  double expr98 = (chi * expr59);
  double expr99 = (chi * expr60);
  double expr100 = (chi * expr62);
  double expr101 = (chi * expr63);
  double expr102 = (expr1 * (gamma * expr27));
  double expr103 = (expr1 * (gamma * expr28));
  double expr104 = (expr1 * (gamma * expr30));
  double expr105 = (expr1 * (gamma * expr32));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = expr13;
  volume_integral->dg_volume_integral_Ex_2 = 0.0;
  volume_integral->dg_volume_integral_Ex_3 = (expr2 * ((expr11 + expr12) - expr10));

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = ((expr20 + expr21) + expr22);
  volume_integral->dg_volume_integral_Ey_2 = 0.0;
  volume_integral->dg_volume_integral_Ey_3 = (expr2 * ((expr21 + expr22) - expr20));

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = ((expr29 + expr31) + expr33);
  volume_integral->dg_volume_integral_Ez_2 = 0.0;
  volume_integral->dg_volume_integral_Ez_3 = (expr2 * ((expr31 + expr33) - expr29));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr43;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = (expr2 * ((expr41 + expr42) - expr40));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr50 + expr52) + expr54);
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = (expr2 * ((expr52 + expr54) - expr50));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr61 + expr62) + expr63);
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = (expr2 * ((expr62 + expr63) - expr61));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = ((expr70 + expr72) + expr74);
  volume_integral->dg_volume_integral_phi_2 = 0.0;
  volume_integral->dg_volume_integral_phi_3 = (expr2 * ((expr72 + expr74) - expr70));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = ((expr81 + expr83) + expr85);
  volume_integral->dg_volume_integral_psi_2 = 0.0;
  volume_integral->dg_volume_integral_psi_3 = (expr2 * ((expr83 + expr85) - expr81));
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_y_volume_integral(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p1_modal_dg_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;
  double Ex_0 = dg_state->dg_state_Ex_0;
  double Ex_1 = dg_state->dg_state_Ex_1;
  double Ex_2 = dg_state->dg_state_Ex_2;
  double Ex_3 = dg_state->dg_state_Ex_3;
  double Ey_0 = dg_state->dg_state_Ey_0;
  double Ey_1 = dg_state->dg_state_Ey_1;
  double Ey_2 = dg_state->dg_state_Ey_2;
  double Ey_3 = dg_state->dg_state_Ey_3;
  double Ez_0 = dg_state->dg_state_Ez_0;
  double Ez_1 = dg_state->dg_state_Ez_1;
  double Ez_2 = dg_state->dg_state_Ez_2;
  double Ez_3 = dg_state->dg_state_Ez_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double expr1 = (c * c);
  double expr2 = (1.0 / sqrt(3.0));
  double expr3 = (expr2 * phi_1);
  double expr4 = (phi_0 - expr3);
  double expr5 = (expr2 * phi_2);
  double expr6 = (1.0 / 3.0);
  double expr7 = (expr6 * phi_3);
  double expr8 = (expr1 * (chi * ((expr4 - expr5) + expr7)));
  double expr9 = (expr1 * (chi * (((phi_0 - expr5) + expr3) - expr7)));
  double expr10 = (expr8 + expr9);
  double expr11 = (expr1 * (chi * ((expr4 + expr5) - expr7)));
  double expr12 = (expr1 * (chi * (((phi_0 + expr3) + expr5) + expr7)));
  double expr13 = ((expr10 + expr11) + expr12);
  double expr14 = (expr2 * Bz_1);
  double expr15 = (Bz_0 - expr14);
  double expr16 = (expr2 * Bz_2);
  double expr17 = (expr6 * Bz_3);
  double expr18 = (expr1 * ((expr15 - expr16) + expr17));
  double expr19 = (expr1 * (((Bz_0 - expr16) + expr14) - expr17));
  double expr20 = (expr18 + expr19);
  double expr21 = (expr1 * ((expr15 + expr16) - expr17));
  double expr22 = (expr1 * (((Bz_0 + expr14) + expr16) + expr17));
  double expr23 = (expr2 * By_1);
  double expr24 = (By_0 - expr23);
  double expr25 = (expr2 * By_2);
  double expr26 = (expr6 * By_3);
  double expr27 = ((expr24 - expr25) + expr26);
  double expr28 = (((By_0 - expr25) + expr23) - expr26);
  double expr29 = (-((expr1 * expr27)) + -((expr1 * expr28)));
  double expr30 = ((expr24 + expr25) - expr26);
  double expr31 = -((expr1 * expr30));
  double expr32 = (((By_0 + expr23) + expr25) + expr26);
  double expr33 = -((expr1 * expr32));
  double expr34 = (expr2 * psi_1);
  double expr35 = (psi_0 - expr34);
  double expr36 = (expr2 * psi_2);
  double expr37 = (expr6 * psi_3);
  double expr38 = (gamma * ((expr35 - expr36) + expr37));
  double expr39 = (gamma * (((psi_0 - expr36) + expr34) - expr37));
  double expr40 = (expr38 + expr39);
  double expr41 = (gamma * ((expr35 + expr36) - expr37));
  double expr42 = (gamma * (((psi_0 + expr34) + expr36) + expr37));
  double expr43 = ((expr40 + expr41) + expr42);
  double expr44 = (expr2 * Ez_1);
  double expr45 = (Ez_0 - expr44);
  double expr46 = (expr2 * Ez_2);
  double expr47 = (expr6 * Ez_3);
  double expr48 = ((expr45 - expr46) + expr47);
  double expr49 = (((Ez_0 - expr46) + expr44) - expr47);
  double expr50 = (-(expr48) + -(expr49));
  double expr51 = ((expr45 + expr46) - expr47);
  double expr52 = -(expr51);
  double expr53 = (((Ez_0 + expr44) + expr46) + expr47);
  double expr54 = -(expr53);
  double expr55 = (expr2 * Ey_1);
  double expr56 = (Ey_0 - expr55);
  double expr57 = (expr2 * Ey_2);
  double expr58 = (expr6 * Ey_3);
  double expr59 = ((expr56 - expr57) + expr58);
  double expr60 = (((Ey_0 - expr57) + expr55) - expr58);
  double expr61 = (expr59 + expr60);
  double expr62 = ((expr56 + expr57) - expr58);
  double expr63 = (((Ey_0 + expr55) + expr57) + expr58);
  double expr64 = (expr2 * Ex_1);
  double expr65 = (Ex_0 - expr64);
  double expr66 = (expr2 * Ex_2);
  double expr67 = (expr6 * Ex_3);
  double expr68 = ((expr65 - expr66) + expr67);
  double expr69 = (((Ex_0 - expr66) + expr64) - expr67);
  double expr70 = ((chi * expr68) + (chi * expr69));
  double expr71 = ((expr65 + expr66) - expr67);
  double expr72 = (chi * expr71);
  double expr73 = (((Ex_0 + expr64) + expr66) + expr67);
  double expr74 = (chi * expr73);
  double expr75 = (expr2 * Bx_1);
  double expr76 = (Bx_0 - expr75);
  double expr77 = (expr2 * Bx_2);
  double expr78 = (expr6 * Bx_3);
  double expr79 = ((expr76 - expr77) + expr78);
  double expr80 = (((Bx_0 - expr77) + expr75) - expr78);
  double expr81 = ((expr1 * (gamma * expr79)) + (expr1 * (gamma * expr80)));
  double expr82 = ((expr76 + expr77) - expr78);
  double expr83 = (expr1 * (gamma * expr82));
  double expr84 = (((Bx_0 + expr75) + expr77) + expr78);
  double expr85 = (expr1 * (gamma * expr84));
  double expr86 = -(expr18);
  double expr87 = -(expr19);
  double expr88 = -(expr21);
  double expr89 = -(expr22);
  double expr90 = (expr1 * expr79);
  double expr91 = (expr1 * expr80);
  double expr92 = (expr1 * expr82);
  double expr93 = (expr1 * expr84);
  double expr94 = -(expr68);
  double expr95 = -(expr69);
  double expr96 = -(expr71);
  double expr97 = -(expr73);
  double expr98 = (chi * expr59);
  double expr99 = (chi * expr60);
  double expr100 = (chi * expr62);
  double expr101 = (chi * expr63);
  double expr102 = (expr1 * (gamma * expr27));
  double expr103 = (expr1 * (gamma * expr28));
  double expr104 = (expr1 * (gamma * expr30));
  double expr105 = (expr1 * (gamma * expr32));

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = 0.0;
  volume_integral->dg_volume_integral_Ex_2 = (((expr86 + expr87) + expr88) + expr89);
  volume_integral->dg_volume_integral_Ex_3 = (expr2 * ((expr87 + expr89) - (expr86 + expr88)));

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = 0.0;
  volume_integral->dg_volume_integral_Ey_2 = expr13;
  volume_integral->dg_volume_integral_Ey_3 = (expr2 * ((expr9 + expr12) - (expr8 + expr11)));

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = 0.0;
  volume_integral->dg_volume_integral_Ez_2 = (((expr90 + expr91) + expr92) + expr93);
  volume_integral->dg_volume_integral_Ez_3 = (expr2 * ((expr91 + expr93) - (expr90 + expr92)));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = (((expr48 + expr49) + expr51) + expr53);
  volume_integral->dg_volume_integral_Bx_3 = (expr2 * ((expr49 + expr53) - (expr48 + expr51)));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = expr43;
  volume_integral->dg_volume_integral_By_3 = (expr2 * ((expr39 + expr42) - (expr38 + expr41)));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = (((expr94 + expr95) + expr96) + expr97);
  volume_integral->dg_volume_integral_Bz_3 = (expr2 * ((expr95 + expr97) - (expr94 + expr96)));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = 0.0;
  volume_integral->dg_volume_integral_phi_2 = (((expr98 + expr99) + expr100) + expr101);
  volume_integral->dg_volume_integral_phi_3 = (expr2 * ((expr99 + expr101) - (expr98 + expr100)));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = 0.0;
  volume_integral->dg_volume_integral_psi_2 = (((expr102 + expr103) + expr104) + expr105);
  volume_integral->dg_volume_integral_psi_3 = (expr2 * ((expr103 + expr105) - (expr102 + expr104)));
}

static inline hyperbolic_maxwell_2d_p1_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  hyperbolic_maxwell_2d_p1_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = hyperbolic_maxwell_2d_p1_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = hyperbolic_maxwell_2d_p1_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_evaluate_reference(const double xi, const double eta, const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state,
    hyperbolic_maxwell_2d_state *U_eval)
{
  hyperbolic_maxwell_2d_p1_modal_dg_basis x_basis;
  hyperbolic_maxwell_2d_p1_modal_dg_x_basis(xi, &x_basis);
  hyperbolic_maxwell_2d_p1_modal_dg_basis y_basis;
  hyperbolic_maxwell_2d_p1_modal_dg_y_basis(eta, &y_basis);

  U_eval->Ex = 
    (dg_state->dg_state_Ex_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ex_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ex_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Ey = 
    (dg_state->dg_state_Ey_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ey_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ey_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ey_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Ez = 
    (dg_state->dg_state_Ez_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ez_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Ez_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Ez_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->phi = 
    (dg_state->dg_state_phi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);
}

static inline void
hyperbolic_maxwell_2d_p1_modal_dg_evaluate(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_coordinates *C_R, const hyperbolic_maxwell_2d_p1_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  hyperbolic_maxwell_2d_p1_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
}

typedef struct {
  double stage_Ex;
  double stage_Ey;
  double stage_Ez;
  double stage_Bx;
  double stage_By;
  double stage_Bz;
  double stage_phi;
  double stage_psi;
} hyperbolic_maxwell_2d_ssp_rk3_stage;

typedef struct {
  hyperbolic_maxwell_2d_ssp_rk3_stage stage1;
  hyperbolic_maxwell_2d_ssp_rk3_stage stage2;
  hyperbolic_maxwell_2d_ssp_rk3_stage stage3;
} hyperbolic_maxwell_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const hyperbolic_maxwell_2d_coordinates *C0, const hyperbolic_maxwell_2d_coordinates *C1,
    const hyperbolic_maxwell_2d_coordinates *C2, const hyperbolic_maxwell_2d_state *U0, const hyperbolic_maxwell_2d_state *U1,
    const hyperbolic_maxwell_2d_state *U2, const hyperbolic_maxwell_2d_state *U0_RHS, const hyperbolic_maxwell_2d_state *U1_RHS,
    const hyperbolic_maxwell_2d_state *U2_RHS, const hyperbolic_maxwell_2d_parameters *P, const double dt,
    hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const hyperbolic_maxwell_2d_coordinates *C0, const hyperbolic_maxwell_2d_coordinates *C1,
    const hyperbolic_maxwell_2d_coordinates *C2, const hyperbolic_maxwell_2d_state *U0, const hyperbolic_maxwell_2d_state *U1,
    const hyperbolic_maxwell_2d_state *U2, const hyperbolic_maxwell_2d_state *U0_RHS, const hyperbolic_maxwell_2d_state *U1_RHS,
    const hyperbolic_maxwell_2d_state *U2_RHS, const hyperbolic_maxwell_2d_parameters *P, const double dt,
    hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const hyperbolic_maxwell_2d_coordinates *C0, const hyperbolic_maxwell_2d_coordinates *C1,
    const hyperbolic_maxwell_2d_coordinates *C2, const hyperbolic_maxwell_2d_state *U0, const hyperbolic_maxwell_2d_state *U1,
    const hyperbolic_maxwell_2d_state *U2, const hyperbolic_maxwell_2d_state *U0_RHS, const hyperbolic_maxwell_2d_state *U1_RHS,
    const hyperbolic_maxwell_2d_state *U2_RHS, const hyperbolic_maxwell_2d_parameters *P, const double dt,
    hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family);
} hyperbolic_maxwell_2d_ssp_rk3_stages_2D;

static inline void
hyperbolic_maxwell_2d_ssp_rk3_x_stage_family(const hyperbolic_maxwell_2d_coordinates *C0, const hyperbolic_maxwell_2d_coordinates *C1,
  const hyperbolic_maxwell_2d_coordinates *C2, const hyperbolic_maxwell_2d_state *U0, const hyperbolic_maxwell_2d_state *U1,
  const hyperbolic_maxwell_2d_state *U2, const hyperbolic_maxwell_2d_state *U0_RHS, const hyperbolic_maxwell_2d_state *U1_RHS,
  const hyperbolic_maxwell_2d_state *U2_RHS, const hyperbolic_maxwell_2d_parameters *P, const double dt,
  hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family)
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
  double phi0 = U0->phi;
  double phi1 = U1->phi;
  double phi2 = U2->phi;
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double phi0_rhs = U0_RHS->phi;
  double phi1_rhs = U1_RHS->phi;
  double phi2_rhs = U2_RHS->phi;
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));
  stage_family->stage1.stage_Ez = (Ez0 + (dt * Ez0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_phi = (phi0 + (dt * phi0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));

  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));
  stage_family->stage2.stage_Ez = ((0.75 * Ez0) + (0.25 * (Ez1 + (dt * Ez1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_phi = ((0.75 * phi0) + (0.25 * (phi1 + (dt * phi1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));

  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
  stage_family->stage3.stage_Ez = (((1.0 / 3.0) * Ez0) + ((2.0 / 3.0) * (Ez2 + (dt * Ez2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_phi = (((1.0 / 3.0) * phi0) + ((2.0 / 3.0) * (phi2 + (dt * phi2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
}

static inline void
hyperbolic_maxwell_2d_ssp_rk3_y_stage_family(const hyperbolic_maxwell_2d_coordinates *C0, const hyperbolic_maxwell_2d_coordinates *C1,
  const hyperbolic_maxwell_2d_coordinates *C2, const hyperbolic_maxwell_2d_state *U0, const hyperbolic_maxwell_2d_state *U1,
  const hyperbolic_maxwell_2d_state *U2, const hyperbolic_maxwell_2d_state *U0_RHS, const hyperbolic_maxwell_2d_state *U1_RHS,
  const hyperbolic_maxwell_2d_state *U2_RHS, const hyperbolic_maxwell_2d_parameters *P, const double dt,
  hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family)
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
  double phi0 = U0->phi;
  double phi1 = U1->phi;
  double phi2 = U2->phi;
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double phi0_rhs = U0_RHS->phi;
  double phi1_rhs = U1_RHS->phi;
  double phi2_rhs = U2_RHS->phi;
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));
  stage_family->stage1.stage_Ez = (Ez0 + (dt * Ez0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_phi = (phi0 + (dt * phi0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));

  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));
  stage_family->stage2.stage_Ez = ((0.75 * Ez0) + (0.25 * (Ez1 + (dt * Ez1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_phi = ((0.75 * phi0) + (0.25 * (phi1 + (dt * phi1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));

  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
  stage_family->stage3.stage_Ez = (((1.0 / 3.0) * Ez0) + ((2.0 / 3.0) * (Ez2 + (dt * Ez2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_phi = (((1.0 / 3.0) * phi0) + ((2.0 / 3.0) * (phi2 + (dt * phi2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
}

static inline void
hyperbolic_maxwell_2d_ssp_rk3_source_stage_family(const hyperbolic_maxwell_2d_coordinates *C0, const hyperbolic_maxwell_2d_coordinates *C1,
  const hyperbolic_maxwell_2d_coordinates *C2, const hyperbolic_maxwell_2d_state *U0, const hyperbolic_maxwell_2d_state *U1,
  const hyperbolic_maxwell_2d_state *U2, const hyperbolic_maxwell_2d_state *U0_RHS, const hyperbolic_maxwell_2d_state *U1_RHS,
  const hyperbolic_maxwell_2d_state *U2_RHS, const hyperbolic_maxwell_2d_parameters *P, const double dt,
  hyperbolic_maxwell_2d_ssp_rk3_stage_family *stage_family)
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
  double phi0 = U0->phi;
  double phi1 = U1->phi;
  double phi2 = U2->phi;
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double phi0_rhs = U0_RHS->phi;
  double phi1_rhs = U1_RHS->phi;
  double phi2_rhs = U2_RHS->phi;
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  stage_family->stage1.stage_Ex = (Ex0 + (dt * Ex0_rhs));
  stage_family->stage1.stage_Ey = (Ey0 + (dt * Ey0_rhs));
  stage_family->stage1.stage_Ez = (Ez0 + (dt * Ez0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_phi = (phi0 + (dt * phi0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));

  stage_family->stage2.stage_Ex = ((0.75 * Ex0) + (0.25 * (Ex1 + (dt * Ex1_rhs))));
  stage_family->stage2.stage_Ey = ((0.75 * Ey0) + (0.25 * (Ey1 + (dt * Ey1_rhs))));
  stage_family->stage2.stage_Ez = ((0.75 * Ez0) + (0.25 * (Ez1 + (dt * Ez1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_phi = ((0.75 * phi0) + (0.25 * (phi1 + (dt * phi1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));

  stage_family->stage3.stage_Ex = (((1.0 / 3.0) * Ex0) + ((2.0 / 3.0) * (Ex2 + (dt * Ex2_rhs))));
  stage_family->stage3.stage_Ey = (((1.0 / 3.0) * Ey0) + ((2.0 / 3.0) * (Ey2 + (dt * Ey2_rhs))));
  stage_family->stage3.stage_Ez = (((1.0 / 3.0) * Ez0) + ((2.0 / 3.0) * (Ez2 + (dt * Ez2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_phi = (((1.0 / 3.0) * phi0) + ((2.0 / 3.0) * (phi2 + (dt * phi2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
}

static inline hyperbolic_maxwell_2d_ssp_rk3_stages_2D
create_stages()
{
  hyperbolic_maxwell_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = hyperbolic_maxwell_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = hyperbolic_maxwell_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = hyperbolic_maxwell_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
hyperbolic_maxwell_2d_ssp_rk3_x_stages_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_state *U_RHS, const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double phi_stage1 = stage_family.stage1.stage_phi;
  double phi_stage2 = stage_family.stage2.stage_phi;
  double phi_stage3 = stage_family.stage3.stage_phi;
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;

  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  return ((fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8) &&
    (fabs(Ez_stage1 - Ez) < 1.0e-8) && (fabs(Ez_stage2 - Ez) < 1.0e-8) && (fabs(Ez_stage3 - Ez) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(phi_stage1 - phi) < 1.0e-8) && (fabs(phi_stage2 - phi) < 1.0e-8) && (fabs(phi_stage3 - phi) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_ssp_rk3_y_stages_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_state *U_RHS, const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double phi_stage1 = stage_family.stage1.stage_phi;
  double phi_stage2 = stage_family.stage2.stage_phi;
  double phi_stage3 = stage_family.stage3.stage_phi;
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;

  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  return ((fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8) &&
    (fabs(Ez_stage1 - Ez) < 1.0e-8) && (fabs(Ez_stage2 - Ez) < 1.0e-8) && (fabs(Ez_stage3 - Ez) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(phi_stage1 - phi) < 1.0e-8) && (fabs(phi_stage2 - phi) < 1.0e-8) && (fabs(phi_stage3 - phi) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_2d_ssp_rk3_source_stages_consistent(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_state *U,
  const hyperbolic_maxwell_2d_state *U_RHS, const hyperbolic_maxwell_2d_parameters *P)
{
  hyperbolic_maxwell_2d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double phi_stage1 = stage_family.stage1.stage_phi;
  double phi_stage2 = stage_family.stage2.stage_phi;
  double phi_stage3 = stage_family.stage3.stage_phi;
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;

  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double phi = U->phi;
  double psi = U->psi;

  return ((fabs(Ex_stage1 - Ex) < 1.0e-8) && (fabs(Ex_stage2 - Ex) < 1.0e-8) && (fabs(Ex_stage3 - Ex) < 1.0e-8) &&
    (fabs(Ey_stage1 - Ey) < 1.0e-8) && (fabs(Ey_stage2 - Ey) < 1.0e-8) && (fabs(Ey_stage3 - Ey) < 1.0e-8) &&
    (fabs(Ez_stage1 - Ez) < 1.0e-8) && (fabs(Ez_stage2 - Ez) < 1.0e-8) && (fabs(Ez_stage3 - Ez) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(phi_stage1 - phi) < 1.0e-8) && (fabs(phi_stage2 - phi) < 1.0e-8) && (fabs(phi_stage3 - phi) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    