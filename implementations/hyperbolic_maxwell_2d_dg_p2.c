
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
  double dg_state_phi_0;
  double dg_state_phi_1;
  double dg_state_phi_2;
  double dg_state_phi_3;
  double dg_state_phi_4;
  double dg_state_phi_5;
  double dg_state_phi_6;
  double dg_state_phi_7;
  double dg_state_phi_8;
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
  double dg_state_psi_3;
  double dg_state_psi_4;
  double dg_state_psi_5;
  double dg_state_psi_6;
  double dg_state_psi_7;
  double dg_state_psi_8;
} hyperbolic_maxwell_2d_p2_modal_dg_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} hyperbolic_maxwell_2d_p2_modal_dg_basis;

typedef struct {
  void (*x_basis)(const double xi, hyperbolic_maxwell_2d_p2_modal_dg_basis *basis);
  void (*y_basis)(const double eta, hyperbolic_maxwell_2d_p2_modal_dg_basis *basis);
} hyperbolic_maxwell_2d_p2_modal_dg_basis_2D;

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_x_basis(const double xi, hyperbolic_maxwell_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_y_basis(const double eta, hyperbolic_maxwell_2d_p2_modal_dg_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline hyperbolic_maxwell_2d_p2_modal_dg_basis_2D
create_basis()
{
  hyperbolic_maxwell_2d_p2_modal_dg_basis_2D basis;

  basis.x_basis = hyperbolic_maxwell_2d_p2_modal_dg_x_basis;
  basis.y_basis = hyperbolic_maxwell_2d_p2_modal_dg_y_basis;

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
} hyperbolic_maxwell_2d_p2_modal_dg_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *dg_reconstruction);
} hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D;

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_x_left_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *left_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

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
  left_reconstruction->dg_reconstruction_phi = (((phi_0 - phi_1) + phi_2) + (eta * ((phi_3 - phi_4) + phi_5)) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * ((phi_6 - phi_7) + phi_8)));
  left_reconstruction->dg_reconstruction_psi = (((psi_0 - psi_1) + psi_2) + (eta * ((psi_3 - psi_4) + psi_5)) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * ((psi_6 - psi_7) + psi_8)));
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_y_left_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *left_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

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
  left_reconstruction->dg_reconstruction_phi = (((phi_0 - phi_3) + phi_6) + (xi * ((phi_1 - phi_4) + phi_7)) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * ((phi_2 - phi_5) + phi_8)));
  left_reconstruction->dg_reconstruction_psi = (((psi_0 - psi_3) + psi_6) + (xi * ((psi_1 - psi_4) + psi_7)) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * ((psi_2 - psi_5) + psi_8)));
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_x_right_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *right_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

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
  right_reconstruction->dg_reconstruction_phi = (((phi_0 + phi_1) + phi_2) + (eta * ((phi_3 + phi_4) + phi_5)) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * ((phi_6 + phi_7) + phi_8)));
  right_reconstruction->dg_reconstruction_psi = (((psi_0 + psi_1) + psi_2) + (eta * ((psi_3 + psi_4) + psi_5)) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * ((psi_6 + psi_7) + psi_8)));
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_y_right_reconstruction(const double xi, const double eta, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_parameters *P, const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
  hyperbolic_maxwell_2d_p2_modal_dg_reconstruction *right_reconstruction)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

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
  right_reconstruction->dg_reconstruction_phi = (((phi_0 + phi_3) + phi_6) + (xi * ((phi_1 + phi_4) + phi_7)) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * ((phi_2 + phi_5) + phi_8)));
  right_reconstruction->dg_reconstruction_psi = (((psi_0 + psi_3) + psi_6) + (xi * ((psi_1 + psi_4) + psi_7)) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * ((psi_2 + psi_5) + psi_8)));
}

static inline hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D
create_left_reconstruction()
{
  hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = hyperbolic_maxwell_2d_p2_modal_dg_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = hyperbolic_maxwell_2d_p2_modal_dg_y_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D
create_right_reconstruction()
{
  hyperbolic_maxwell_2d_p2_modal_dg_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = hyperbolic_maxwell_2d_p2_modal_dg_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = hyperbolic_maxwell_2d_p2_modal_dg_y_right_reconstruction;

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
  double dg_volume_integral_phi_0;
  double dg_volume_integral_phi_1;
  double dg_volume_integral_phi_2;
  double dg_volume_integral_phi_3;
  double dg_volume_integral_phi_4;
  double dg_volume_integral_phi_5;
  double dg_volume_integral_phi_6;
  double dg_volume_integral_phi_7;
  double dg_volume_integral_phi_8;
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
  double dg_volume_integral_psi_3;
  double dg_volume_integral_psi_4;
  double dg_volume_integral_psi_5;
  double dg_volume_integral_psi_6;
  double dg_volume_integral_psi_7;
  double dg_volume_integral_psi_8;
} hyperbolic_maxwell_2d_p2_modal_dg_volume_integral;

typedef struct {
  void (*x_volume_integral)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral);
  void (*y_volume_integral)(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
    const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral);
} hyperbolic_maxwell_2d_p2_modal_dg_volume_integrals_2D;

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_x_volume_integral(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
  double expr1 = (c * c);
  double expr2 = (4.0 * (expr1 * (chi * phi_0)));
  double expr3 = (expr1 * Bz_0);
  double expr4 = (4.0 * (gamma * psi_0));
  double expr5 = (expr1 * (chi * phi_1));
  double expr6 = (expr1 * Bz_1);
  double expr7 = (gamma * psi_1);
  double expr8 = (4.0 / 3.0);
  double expr9 = (expr1 * (chi * phi_3));
  double expr10 = (expr1 * Bz_3);
  double expr11 = (gamma * psi_3);
  double expr12 = (expr8 * (expr1 * (chi * phi_4)));
  double expr13 = (expr1 * Bz_4);
  double expr14 = (expr8 * (gamma * psi_4));
  double expr15 = (4.0 / 5.0);

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = expr2;
  volume_integral->dg_volume_integral_Ex_2 = (4.0 * expr5);
  volume_integral->dg_volume_integral_Ex_3 = 0.0;
  volume_integral->dg_volume_integral_Ex_4 = (expr8 * expr9);
  volume_integral->dg_volume_integral_Ex_5 = expr12;
  volume_integral->dg_volume_integral_Ex_6 = 0.0;
  volume_integral->dg_volume_integral_Ex_7 = (expr15 * (expr1 * (chi * phi_6)));
  volume_integral->dg_volume_integral_Ex_8 = (expr15 * (expr1 * (chi * phi_7)));

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = (4.0 * expr3);
  volume_integral->dg_volume_integral_Ey_2 = (4.0 * expr6);
  volume_integral->dg_volume_integral_Ey_3 = 0.0;
  volume_integral->dg_volume_integral_Ey_4 = (expr8 * expr10);
  volume_integral->dg_volume_integral_Ey_5 = (expr8 * expr13);
  volume_integral->dg_volume_integral_Ey_6 = 0.0;
  volume_integral->dg_volume_integral_Ey_7 = (expr15 * (expr1 * Bz_6));
  volume_integral->dg_volume_integral_Ey_8 = (expr15 * (expr1 * Bz_7));

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = (4.0 * -((expr1 * By_0)));
  volume_integral->dg_volume_integral_Ez_2 = (4.0 * -((expr1 * By_1)));
  volume_integral->dg_volume_integral_Ez_3 = 0.0;
  volume_integral->dg_volume_integral_Ez_4 = (expr8 * -((expr1 * By_3)));
  volume_integral->dg_volume_integral_Ez_5 = (expr8 * -((expr1 * By_4)));
  volume_integral->dg_volume_integral_Ez_6 = 0.0;
  volume_integral->dg_volume_integral_Ez_7 = (expr15 * -((expr1 * By_6)));
  volume_integral->dg_volume_integral_Ez_8 = (expr15 * -((expr1 * By_7)));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr4;
  volume_integral->dg_volume_integral_Bx_2 = (4.0 * expr7);
  volume_integral->dg_volume_integral_Bx_3 = 0.0;
  volume_integral->dg_volume_integral_Bx_4 = (expr8 * expr11);
  volume_integral->dg_volume_integral_Bx_5 = expr14;
  volume_integral->dg_volume_integral_Bx_6 = 0.0;
  volume_integral->dg_volume_integral_Bx_7 = (expr15 * (gamma * psi_6));
  volume_integral->dg_volume_integral_Bx_8 = (expr15 * (gamma * psi_7));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = (4.0 * -(Ez_0));
  volume_integral->dg_volume_integral_By_2 = (4.0 * -(Ez_1));
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = (expr8 * -(Ez_3));
  volume_integral->dg_volume_integral_By_5 = (expr8 * -(Ez_4));
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = (expr15 * -(Ez_6));
  volume_integral->dg_volume_integral_By_8 = (expr15 * -(Ez_7));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = (4.0 * Ey_0);
  volume_integral->dg_volume_integral_Bz_2 = (4.0 * Ey_1);
  volume_integral->dg_volume_integral_Bz_3 = 0.0;
  volume_integral->dg_volume_integral_Bz_4 = (expr8 * Ey_3);
  volume_integral->dg_volume_integral_Bz_5 = (expr8 * Ey_4);
  volume_integral->dg_volume_integral_Bz_6 = 0.0;
  volume_integral->dg_volume_integral_Bz_7 = (expr15 * Ey_6);
  volume_integral->dg_volume_integral_Bz_8 = (expr15 * Ey_7);

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = (4.0 * (chi * Ex_0));
  volume_integral->dg_volume_integral_phi_2 = (4.0 * (chi * Ex_1));
  volume_integral->dg_volume_integral_phi_3 = 0.0;
  volume_integral->dg_volume_integral_phi_4 = (expr8 * (chi * Ex_3));
  volume_integral->dg_volume_integral_phi_5 = (expr8 * (chi * Ex_4));
  volume_integral->dg_volume_integral_phi_6 = 0.0;
  volume_integral->dg_volume_integral_phi_7 = (expr15 * (chi * Ex_6));
  volume_integral->dg_volume_integral_phi_8 = (expr15 * (chi * Ex_7));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = (4.0 * (expr1 * (gamma * Bx_0)));
  volume_integral->dg_volume_integral_psi_2 = (4.0 * (expr1 * (gamma * Bx_1)));
  volume_integral->dg_volume_integral_psi_3 = 0.0;
  volume_integral->dg_volume_integral_psi_4 = (expr8 * (expr1 * (gamma * Bx_3)));
  volume_integral->dg_volume_integral_psi_5 = (expr8 * (expr1 * (gamma * Bx_4)));
  volume_integral->dg_volume_integral_psi_6 = 0.0;
  volume_integral->dg_volume_integral_psi_7 = (expr15 * (expr1 * (gamma * Bx_6)));
  volume_integral->dg_volume_integral_psi_8 = (expr15 * (expr1 * (gamma * Bx_7)));
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_y_volume_integral(const hyperbolic_maxwell_2d_coordinates *C, const hyperbolic_maxwell_2d_parameters *P,
  const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state, hyperbolic_maxwell_2d_p2_modal_dg_volume_integral *volume_integral)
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
  double phi_0 = dg_state->dg_state_phi_0;
  double phi_1 = dg_state->dg_state_phi_1;
  double phi_2 = dg_state->dg_state_phi_2;
  double phi_3 = dg_state->dg_state_phi_3;
  double phi_4 = dg_state->dg_state_phi_4;
  double phi_5 = dg_state->dg_state_phi_5;
  double phi_6 = dg_state->dg_state_phi_6;
  double phi_7 = dg_state->dg_state_phi_7;
  double phi_8 = dg_state->dg_state_phi_8;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
  double expr1 = (c * c);
  double expr2 = (4.0 * (expr1 * (chi * phi_0)));
  double expr3 = (expr1 * Bz_0);
  double expr4 = (4.0 * (gamma * psi_0));
  double expr5 = (expr1 * (chi * phi_1));
  double expr6 = (expr1 * Bz_1);
  double expr7 = (gamma * psi_1);
  double expr8 = (4.0 / 3.0);
  double expr9 = (expr1 * (chi * phi_3));
  double expr10 = (expr1 * Bz_3);
  double expr11 = (gamma * psi_3);
  double expr12 = (expr8 * (expr1 * (chi * phi_4)));
  double expr13 = (expr1 * Bz_4);
  double expr14 = (expr8 * (gamma * psi_4));
  double expr15 = (4.0 / 5.0);

  volume_integral->dg_volume_integral_Ex_0 = 0.0;
  volume_integral->dg_volume_integral_Ex_1 = 0.0;
  volume_integral->dg_volume_integral_Ex_2 = 0.0;
  volume_integral->dg_volume_integral_Ex_3 = (4.0 * -(expr3));
  volume_integral->dg_volume_integral_Ex_4 = (expr8 * -(expr6));
  volume_integral->dg_volume_integral_Ex_5 = (expr15 * -((expr1 * Bz_2)));
  volume_integral->dg_volume_integral_Ex_6 = (4.0 * -(expr10));
  volume_integral->dg_volume_integral_Ex_7 = (expr8 * -(expr13));
  volume_integral->dg_volume_integral_Ex_8 = (expr15 * -((expr1 * Bz_5)));

  volume_integral->dg_volume_integral_Ey_0 = 0.0;
  volume_integral->dg_volume_integral_Ey_1 = 0.0;
  volume_integral->dg_volume_integral_Ey_2 = 0.0;
  volume_integral->dg_volume_integral_Ey_3 = expr2;
  volume_integral->dg_volume_integral_Ey_4 = (expr8 * expr5);
  volume_integral->dg_volume_integral_Ey_5 = (expr15 * (expr1 * (chi * phi_2)));
  volume_integral->dg_volume_integral_Ey_6 = (4.0 * expr9);
  volume_integral->dg_volume_integral_Ey_7 = expr12;
  volume_integral->dg_volume_integral_Ey_8 = (expr15 * (expr1 * (chi * phi_5)));

  volume_integral->dg_volume_integral_Ez_0 = 0.0;
  volume_integral->dg_volume_integral_Ez_1 = 0.0;
  volume_integral->dg_volume_integral_Ez_2 = 0.0;
  volume_integral->dg_volume_integral_Ez_3 = (4.0 * (expr1 * Bx_0));
  volume_integral->dg_volume_integral_Ez_4 = (expr8 * (expr1 * Bx_1));
  volume_integral->dg_volume_integral_Ez_5 = (expr15 * (expr1 * Bx_2));
  volume_integral->dg_volume_integral_Ez_6 = (4.0 * (expr1 * Bx_3));
  volume_integral->dg_volume_integral_Ez_7 = (expr8 * (expr1 * Bx_4));
  volume_integral->dg_volume_integral_Ez_8 = (expr15 * (expr1 * Bx_5));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = (4.0 * Ez_0);
  volume_integral->dg_volume_integral_Bx_4 = (expr8 * Ez_1);
  volume_integral->dg_volume_integral_Bx_5 = (expr15 * Ez_2);
  volume_integral->dg_volume_integral_Bx_6 = (4.0 * Ez_3);
  volume_integral->dg_volume_integral_Bx_7 = (expr8 * Ez_4);
  volume_integral->dg_volume_integral_Bx_8 = (expr15 * Ez_5);

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = expr4;
  volume_integral->dg_volume_integral_By_4 = (expr8 * expr7);
  volume_integral->dg_volume_integral_By_5 = (expr15 * (gamma * psi_2));
  volume_integral->dg_volume_integral_By_6 = (4.0 * expr11);
  volume_integral->dg_volume_integral_By_7 = expr14;
  volume_integral->dg_volume_integral_By_8 = (expr15 * (gamma * psi_5));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = (4.0 * -(Ex_0));
  volume_integral->dg_volume_integral_Bz_4 = (expr8 * -(Ex_1));
  volume_integral->dg_volume_integral_Bz_5 = (expr15 * -(Ex_2));
  volume_integral->dg_volume_integral_Bz_6 = (4.0 * -(Ex_3));
  volume_integral->dg_volume_integral_Bz_7 = (expr8 * -(Ex_4));
  volume_integral->dg_volume_integral_Bz_8 = (expr15 * -(Ex_5));

  volume_integral->dg_volume_integral_phi_0 = 0.0;
  volume_integral->dg_volume_integral_phi_1 = 0.0;
  volume_integral->dg_volume_integral_phi_2 = 0.0;
  volume_integral->dg_volume_integral_phi_3 = (4.0 * (chi * Ey_0));
  volume_integral->dg_volume_integral_phi_4 = (expr8 * (chi * Ey_1));
  volume_integral->dg_volume_integral_phi_5 = (expr15 * (chi * Ey_2));
  volume_integral->dg_volume_integral_phi_6 = (4.0 * (chi * Ey_3));
  volume_integral->dg_volume_integral_phi_7 = (expr8 * (chi * Ey_4));
  volume_integral->dg_volume_integral_phi_8 = (expr15 * (chi * Ey_5));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = 0.0;
  volume_integral->dg_volume_integral_psi_2 = 0.0;
  volume_integral->dg_volume_integral_psi_3 = (4.0 * (expr1 * (gamma * By_0)));
  volume_integral->dg_volume_integral_psi_4 = (expr8 * (expr1 * (gamma * By_1)));
  volume_integral->dg_volume_integral_psi_5 = (expr15 * (expr1 * (gamma * By_2)));
  volume_integral->dg_volume_integral_psi_6 = (4.0 * (expr1 * (gamma * By_3)));
  volume_integral->dg_volume_integral_psi_7 = (expr8 * (expr1 * (gamma * By_4)));
  volume_integral->dg_volume_integral_psi_8 = (expr15 * (expr1 * (gamma * By_5)));
}

static inline hyperbolic_maxwell_2d_p2_modal_dg_volume_integrals_2D
create_volume_integrals()
{
  hyperbolic_maxwell_2d_p2_modal_dg_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = hyperbolic_maxwell_2d_p2_modal_dg_x_volume_integral;
  volume_integrals.y_volume_integral = hyperbolic_maxwell_2d_p2_modal_dg_y_volume_integral;

  return volume_integrals;
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_evaluate_reference(const double xi, const double eta, const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
    hyperbolic_maxwell_2d_state *U_eval)
{
  hyperbolic_maxwell_2d_p2_modal_dg_basis x_basis;
  hyperbolic_maxwell_2d_p2_modal_dg_x_basis(xi, &x_basis);
  hyperbolic_maxwell_2d_p2_modal_dg_basis y_basis;
  hyperbolic_maxwell_2d_p2_modal_dg_y_basis(eta, &y_basis);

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

  U_eval->phi = 
    (dg_state->dg_state_phi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_phi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_phi_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_phi_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_phi_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_psi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_psi_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);
}

static inline void
hyperbolic_maxwell_2d_p2_modal_dg_evaluate(const hyperbolic_maxwell_2d_coordinates *C_L, const hyperbolic_maxwell_2d_coordinates *C,
  const hyperbolic_maxwell_2d_coordinates *C_R, const hyperbolic_maxwell_2d_p2_modal_dg_state *dg_state,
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

  hyperbolic_maxwell_2d_p2_modal_dg_evaluate_reference(xi, eta, dg_state, U_eval);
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
                    