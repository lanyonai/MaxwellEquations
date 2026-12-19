
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double z;
} hyperbolic_maxwell_3d_coordinates;

typedef struct {
  double Ex;
  double Ey;
  double Ez;
  double Bx;
  double By;
  double Bz;
  double phi;
  double psi;
} hyperbolic_maxwell_3d_state;

static inline bool
hyperbolic_maxwell_3d_state_valid(const hyperbolic_maxwell_3d_state *U)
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
} hyperbolic_maxwell_3d_parameters;

static inline bool
hyperbolic_maxwell_3d_parameters_valid(const hyperbolic_maxwell_3d_parameters *P)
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
} hyperbolic_maxwell_3d_flux;

typedef struct {
  void (*x_flux)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_flux *flux);
  void (*y_flux)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_flux *flux);
  void (*z_flux)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_flux *flux);
} hyperbolic_maxwell_3d_fluxes_3D;

static inline void
hyperbolic_maxwell_3d_x_flux(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr4 = (expr1 * By);
  double expr5 = (gamma * psi);
  double expr6 = (expr1 * Bx);

  flux->flux_Ex = expr2;
  flux->flux_Ey = expr3;
  flux->flux_Ez = -(expr4);
  flux->flux_Bx = expr5;
  flux->flux_By = -(Ez);
  flux->flux_Bz = Ey;
  flux->flux_phi = (chi * Ex);
  flux->flux_psi = (expr1 * (gamma * Bx));
}

static inline void
hyperbolic_maxwell_3d_y_flux(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr4 = (expr1 * By);
  double expr5 = (gamma * psi);
  double expr6 = (expr1 * Bx);

  flux->flux_Ex = -(expr3);
  flux->flux_Ey = expr2;
  flux->flux_Ez = expr6;
  flux->flux_Bx = Ez;
  flux->flux_By = expr5;
  flux->flux_Bz = -(Ex);
  flux->flux_phi = (chi * Ey);
  flux->flux_psi = (expr1 * (gamma * By));
}

static inline void
hyperbolic_maxwell_3d_z_flux(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr4 = (expr1 * By);
  double expr5 = (gamma * psi);
  double expr6 = (expr1 * Bx);

  flux->flux_Ex = expr4;
  flux->flux_Ey = -(expr6);
  flux->flux_Ez = expr2;
  flux->flux_Bx = -(Ey);
  flux->flux_By = Ex;
  flux->flux_Bz = expr5;
  flux->flux_phi = (chi * Ez);
  flux->flux_psi = (expr1 * (gamma * Bz));
}

static inline hyperbolic_maxwell_3d_fluxes_3D
create_fluxes()
{
  hyperbolic_maxwell_3d_fluxes_3D fluxes;

  fluxes.x_flux = hyperbolic_maxwell_3d_x_flux;
  fluxes.y_flux = hyperbolic_maxwell_3d_y_flux;
  fluxes.z_flux = hyperbolic_maxwell_3d_z_flux;
  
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
} hyperbolic_maxwell_3d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_wavespeed *wavespeed);
  void (*y_wavespeed)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_wavespeed *wavespeed);
  void (*z_wavespeed)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_wavespeed *wavespeed);
} hyperbolic_maxwell_3d_wavespeed_estimate_3D;

static inline void
hyperbolic_maxwell_3d_x_wavespeed(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
hyperbolic_maxwell_3d_y_wavespeed(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
hyperbolic_maxwell_3d_z_wavespeed(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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

static inline hyperbolic_maxwell_3d_wavespeed_estimate_3D
create_wavespeeds()
{
  hyperbolic_maxwell_3d_wavespeed_estimate_3D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = hyperbolic_maxwell_3d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = hyperbolic_maxwell_3d_y_wavespeed;
  wavespeed_estimate.z_wavespeed = hyperbolic_maxwell_3d_z_wavespeed;
  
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
  double Ex_z;
  double Ey_z;
  double Ez_z;
  double Bx_z;
  double By_z;
  double Bz_z;
  double phi_z;
  double psi_z;
} hyperbolic_maxwell_3d_gradient;

typedef struct {
  double diffusive_flux_Ex;
  double diffusive_flux_Ey;
  double diffusive_flux_Ez;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
  double diffusive_flux_phi;
  double diffusive_flux_psi;
} hyperbolic_maxwell_3d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_gradient *DU, hyperbolic_maxwell_3d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_gradient *DU, hyperbolic_maxwell_3d_diffusive_flux *flux);
  void (*z_diffusive_flux)(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
    const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_gradient *DU, hyperbolic_maxwell_3d_diffusive_flux *flux);
} hyperbolic_maxwell_3d_diffusive_fluxes_3D;

static inline void
hyperbolic_maxwell_3d_x_diffusive_flux(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_gradient *DU, hyperbolic_maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Ex_z = DU->Ex_z;
  double Ey_z = DU->Ey_z;
  double Ez_z = DU->Ez_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double phi_z = DU->phi_z;
  double psi_z = DU->psi_z;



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
hyperbolic_maxwell_3d_y_diffusive_flux(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_gradient *DU, hyperbolic_maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Ex_z = DU->Ex_z;
  double Ey_z = DU->Ey_z;
  double Ez_z = DU->Ez_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double phi_z = DU->phi_z;
  double psi_z = DU->psi_z;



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
hyperbolic_maxwell_3d_z_diffusive_flux(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_gradient *DU, hyperbolic_maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Ex_z = DU->Ex_z;
  double Ey_z = DU->Ey_z;
  double Ez_z = DU->Ez_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double phi_z = DU->phi_z;
  double psi_z = DU->psi_z;



  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_phi = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
}

static inline hyperbolic_maxwell_3d_diffusive_fluxes_3D
create_diffusive_fluxes()
{
  hyperbolic_maxwell_3d_diffusive_fluxes_3D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = hyperbolic_maxwell_3d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = hyperbolic_maxwell_3d_y_diffusive_flux;
  diffusive_fluxes.z_diffusive_flux = hyperbolic_maxwell_3d_z_diffusive_flux;
  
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
} hyperbolic_maxwell_3d_source;

static inline void
hyperbolic_maxwell_3d_source_term(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_source *source)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
} hyperbolic_maxwell_3d_source_speed;

static inline void
hyperbolic_maxwell_3d_source_speed_estimate(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_parameters *P,
  const hyperbolic_maxwell_3d_state *U, hyperbolic_maxwell_3d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
} hyperbolic_maxwell_3d_hll_wave;

typedef struct {
  hyperbolic_maxwell_3d_hll_wave wave1;
  hyperbolic_maxwell_3d_hll_wave wave2;
} hyperbolic_maxwell_3d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_wave_family *wave_family);
  void (*y_wave_family)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_wave_family *wave_family);
  void (*z_wave_family)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_wave_family *wave_family);
} hyperbolic_maxwell_3d_hll_waves_3D;

static inline void
hyperbolic_maxwell_3d_hll_x_wave_family(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr20 = (expr7 * By_R);
  double expr21 = (expr7 * By_L);
  double expr22 = ((expr19 - (-(expr20) - -(expr21))) / expr9);
  double expr23 = (Bx_R - Bx_L);
  double expr24 = (0.5 * expr23);
  double expr25 = (0.5 * (expr5 * expr23));
  double expr26 = ((gamma * psi_R) - (gamma * psi_L));
  double expr27 = ((expr25 - expr26) / expr9);
  double expr28 = (By_R - By_L);
  double expr29 = (0.5 * expr28);
  double expr30 = (0.5 * (expr5 * expr28));
  double expr31 = ((expr30 - (-(Ez_R) - -(Ez_L))) / expr9);
  double expr32 = (Bz_R - Bz_L);
  double expr33 = (0.5 * expr32);
  double expr34 = (0.5 * (expr5 * expr32));
  double expr35 = ((expr34 - expr11) / expr9);
  double expr36 = (phi_R - phi_L);
  double expr37 = (0.5 * expr36);
  double expr38 = (0.5 * (expr5 * expr36));
  double expr39 = ((expr38 - ((chi * Ex_R) - (chi * Ex_L))) / expr9);
  double expr40 = (psi_R - psi_L);
  double expr41 = (0.5 * expr40);
  double expr42 = (0.5 * (expr5 * expr40));
  double expr43 = ((expr42 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9);
  double expr44 = ((expr6 - (-(expr14) - -(expr15))) / expr9);
  double expr45 = ((expr13 - expr8) / expr9);
  double expr46 = (expr7 * Bx_R);
  double expr47 = (expr7 * Bx_L);
  double expr48 = ((expr19 - (expr46 - expr47)) / expr9);
  double expr49 = ((expr25 - expr17) / expr9);
  double expr50 = ((expr30 - expr26) / expr9);
  double expr51 = ((expr34 - (-(Ex_R) - -(Ex_L))) / expr9);
  double expr52 = ((expr38 - ((chi * Ey_R) - (chi * Ey_L))) / expr9);
  double expr53 = ((expr42 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9);
  double expr54 = ((expr6 - (expr20 - expr21)) / expr9);
  double expr55 = ((expr13 - (-(expr46) - -(expr47))) / expr9);
  double expr56 = ((expr19 - expr8) / expr9);
  double expr57 = ((expr25 - (-(Ey_R) - -(Ey_L))) / expr9);
  double expr58 = ((expr30 - expr1) / expr9);
  double expr59 = ((expr34 - expr26) / expr9);
  double expr60 = ((expr38 - ((chi * Ez_R) - (chi * Ez_L))) / expr9);
  double expr61 = ((expr42 - ((expr7 * (gamma * Bz_R)) - (expr7 * (gamma * Bz_L)))) / expr9);

  wave_family->wave1.wave_Ex = (expr2 + expr10);
  wave_family->wave1.wave_Ey = (expr12 + expr16);
  wave_family->wave1.wave_Ez = (expr18 + expr22);
  wave_family->wave1.wave_Bx = (expr24 + expr27);
  wave_family->wave1.wave_By = (expr29 + expr31);
  wave_family->wave1.wave_Bz = (expr33 + expr35);
  wave_family->wave1.wave_phi = (expr37 + expr39);
  wave_family->wave1.wave_psi = (expr41 + expr43);

  wave_family->wave2.wave_Ex = (expr2 - expr10);
  wave_family->wave2.wave_Ey = (expr12 - expr16);
  wave_family->wave2.wave_Ez = (expr18 - expr22);
  wave_family->wave2.wave_Bx = (expr24 - expr27);
  wave_family->wave2.wave_By = (expr29 - expr31);
  wave_family->wave2.wave_Bz = (expr33 - expr35);
  wave_family->wave2.wave_phi = (expr37 - expr39);
  wave_family->wave2.wave_psi = (expr41 - expr43);
}

static inline void
hyperbolic_maxwell_3d_hll_y_wave_family(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr20 = (expr7 * By_R);
  double expr21 = (expr7 * By_L);
  double expr22 = ((expr19 - (-(expr20) - -(expr21))) / expr9);
  double expr23 = (Bx_R - Bx_L);
  double expr24 = (0.5 * expr23);
  double expr25 = (0.5 * (expr5 * expr23));
  double expr26 = ((gamma * psi_R) - (gamma * psi_L));
  double expr27 = ((expr25 - expr26) / expr9);
  double expr28 = (By_R - By_L);
  double expr29 = (0.5 * expr28);
  double expr30 = (0.5 * (expr5 * expr28));
  double expr31 = ((expr30 - (-(Ez_R) - -(Ez_L))) / expr9);
  double expr32 = (Bz_R - Bz_L);
  double expr33 = (0.5 * expr32);
  double expr34 = (0.5 * (expr5 * expr32));
  double expr35 = ((expr34 - expr11) / expr9);
  double expr36 = (phi_R - phi_L);
  double expr37 = (0.5 * expr36);
  double expr38 = (0.5 * (expr5 * expr36));
  double expr39 = ((expr38 - ((chi * Ex_R) - (chi * Ex_L))) / expr9);
  double expr40 = (psi_R - psi_L);
  double expr41 = (0.5 * expr40);
  double expr42 = (0.5 * (expr5 * expr40));
  double expr43 = ((expr42 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9);
  double expr44 = ((expr6 - (-(expr14) - -(expr15))) / expr9);
  double expr45 = ((expr13 - expr8) / expr9);
  double expr46 = (expr7 * Bx_R);
  double expr47 = (expr7 * Bx_L);
  double expr48 = ((expr19 - (expr46 - expr47)) / expr9);
  double expr49 = ((expr25 - expr17) / expr9);
  double expr50 = ((expr30 - expr26) / expr9);
  double expr51 = ((expr34 - (-(Ex_R) - -(Ex_L))) / expr9);
  double expr52 = ((expr38 - ((chi * Ey_R) - (chi * Ey_L))) / expr9);
  double expr53 = ((expr42 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9);
  double expr54 = ((expr6 - (expr20 - expr21)) / expr9);
  double expr55 = ((expr13 - (-(expr46) - -(expr47))) / expr9);
  double expr56 = ((expr19 - expr8) / expr9);
  double expr57 = ((expr25 - (-(Ey_R) - -(Ey_L))) / expr9);
  double expr58 = ((expr30 - expr1) / expr9);
  double expr59 = ((expr34 - expr26) / expr9);
  double expr60 = ((expr38 - ((chi * Ez_R) - (chi * Ez_L))) / expr9);
  double expr61 = ((expr42 - ((expr7 * (gamma * Bz_R)) - (expr7 * (gamma * Bz_L)))) / expr9);

  wave_family->wave1.wave_Ex = (expr2 + expr44);
  wave_family->wave1.wave_Ey = (expr12 + expr45);
  wave_family->wave1.wave_Ez = (expr18 + expr48);
  wave_family->wave1.wave_Bx = (expr24 + expr49);
  wave_family->wave1.wave_By = (expr29 + expr50);
  wave_family->wave1.wave_Bz = (expr33 + expr51);
  wave_family->wave1.wave_phi = (expr37 + expr52);
  wave_family->wave1.wave_psi = (expr41 + expr53);

  wave_family->wave2.wave_Ex = (expr2 - expr44);
  wave_family->wave2.wave_Ey = (expr12 - expr45);
  wave_family->wave2.wave_Ez = (expr18 - expr48);
  wave_family->wave2.wave_Bx = (expr24 - expr49);
  wave_family->wave2.wave_By = (expr29 - expr50);
  wave_family->wave2.wave_Bz = (expr33 - expr51);
  wave_family->wave2.wave_phi = (expr37 - expr52);
  wave_family->wave2.wave_psi = (expr41 - expr53);
}

static inline void
hyperbolic_maxwell_3d_hll_z_wave_family(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr20 = (expr7 * By_R);
  double expr21 = (expr7 * By_L);
  double expr22 = ((expr19 - (-(expr20) - -(expr21))) / expr9);
  double expr23 = (Bx_R - Bx_L);
  double expr24 = (0.5 * expr23);
  double expr25 = (0.5 * (expr5 * expr23));
  double expr26 = ((gamma * psi_R) - (gamma * psi_L));
  double expr27 = ((expr25 - expr26) / expr9);
  double expr28 = (By_R - By_L);
  double expr29 = (0.5 * expr28);
  double expr30 = (0.5 * (expr5 * expr28));
  double expr31 = ((expr30 - (-(Ez_R) - -(Ez_L))) / expr9);
  double expr32 = (Bz_R - Bz_L);
  double expr33 = (0.5 * expr32);
  double expr34 = (0.5 * (expr5 * expr32));
  double expr35 = ((expr34 - expr11) / expr9);
  double expr36 = (phi_R - phi_L);
  double expr37 = (0.5 * expr36);
  double expr38 = (0.5 * (expr5 * expr36));
  double expr39 = ((expr38 - ((chi * Ex_R) - (chi * Ex_L))) / expr9);
  double expr40 = (psi_R - psi_L);
  double expr41 = (0.5 * expr40);
  double expr42 = (0.5 * (expr5 * expr40));
  double expr43 = ((expr42 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9);
  double expr44 = ((expr6 - (-(expr14) - -(expr15))) / expr9);
  double expr45 = ((expr13 - expr8) / expr9);
  double expr46 = (expr7 * Bx_R);
  double expr47 = (expr7 * Bx_L);
  double expr48 = ((expr19 - (expr46 - expr47)) / expr9);
  double expr49 = ((expr25 - expr17) / expr9);
  double expr50 = ((expr30 - expr26) / expr9);
  double expr51 = ((expr34 - (-(Ex_R) - -(Ex_L))) / expr9);
  double expr52 = ((expr38 - ((chi * Ey_R) - (chi * Ey_L))) / expr9);
  double expr53 = ((expr42 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9);
  double expr54 = ((expr6 - (expr20 - expr21)) / expr9);
  double expr55 = ((expr13 - (-(expr46) - -(expr47))) / expr9);
  double expr56 = ((expr19 - expr8) / expr9);
  double expr57 = ((expr25 - (-(Ey_R) - -(Ey_L))) / expr9);
  double expr58 = ((expr30 - expr1) / expr9);
  double expr59 = ((expr34 - expr26) / expr9);
  double expr60 = ((expr38 - ((chi * Ez_R) - (chi * Ez_L))) / expr9);
  double expr61 = ((expr42 - ((expr7 * (gamma * Bz_R)) - (expr7 * (gamma * Bz_L)))) / expr9);

  wave_family->wave1.wave_Ex = (expr2 + expr54);
  wave_family->wave1.wave_Ey = (expr12 + expr55);
  wave_family->wave1.wave_Ez = (expr18 + expr56);
  wave_family->wave1.wave_Bx = (expr24 + expr57);
  wave_family->wave1.wave_By = (expr29 + expr58);
  wave_family->wave1.wave_Bz = (expr33 + expr59);
  wave_family->wave1.wave_phi = (expr37 + expr60);
  wave_family->wave1.wave_psi = (expr41 + expr61);

  wave_family->wave2.wave_Ex = (expr2 - expr54);
  wave_family->wave2.wave_Ey = (expr12 - expr55);
  wave_family->wave2.wave_Ez = (expr18 - expr56);
  wave_family->wave2.wave_Bx = (expr24 - expr57);
  wave_family->wave2.wave_By = (expr29 - expr58);
  wave_family->wave2.wave_Bz = (expr33 - expr59);
  wave_family->wave2.wave_phi = (expr37 - expr60);
  wave_family->wave2.wave_psi = (expr41 - expr61);
}

static inline hyperbolic_maxwell_3d_hll_waves_3D
create_waves()
{
  hyperbolic_maxwell_3d_hll_waves_3D waves;

  waves.x_wave_family = hyperbolic_maxwell_3d_hll_x_wave_family;
  waves.y_wave_family = hyperbolic_maxwell_3d_hll_y_wave_family;
  waves.z_wave_family = hyperbolic_maxwell_3d_hll_z_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_maxwell_3d_hll_x_waves_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_maxwell_3d_hll_y_waves_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_maxwell_3d_hll_z_waves_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_z_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_maxwell_3d_hll_x_waves_valid(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R, const hyperbolic_maxwell_3d_parameters *P)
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

  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_maxwell_3d_hll_y_waves_valid(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R, const hyperbolic_maxwell_3d_parameters *P)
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

  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_maxwell_3d_hll_z_waves_valid(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R, const hyperbolic_maxwell_3d_parameters *P)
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

  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} hyperbolic_maxwell_3d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_speed_family *speed_family);
  void (*y_speed_family)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_speed_family *speed_family);
  void (*z_speed_family)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_speed_family *speed_family);
} hyperbolic_maxwell_3d_hll_speeds_3D;

static inline void
hyperbolic_maxwell_3d_hll_x_speed_family(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
hyperbolic_maxwell_3d_hll_y_speed_family(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
hyperbolic_maxwell_3d_hll_z_speed_family(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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

static inline hyperbolic_maxwell_3d_hll_speeds_3D
create_speeds()
{
  hyperbolic_maxwell_3d_hll_speeds_3D speeds;

  speeds.x_speed_family = hyperbolic_maxwell_3d_hll_x_speed_family;
  speeds.y_speed_family = hyperbolic_maxwell_3d_hll_y_speed_family;
  speeds.z_speed_family = hyperbolic_maxwell_3d_hll_z_speed_family;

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
} hyperbolic_maxwell_3d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *fluctuation);
  void (*z_fluctuation)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *fluctuation);
} hyperbolic_maxwell_3d_hll_fluctuations_3D;

static inline void
hyperbolic_maxwell_3d_hll_x_left_fluctuation(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_3d_hll_speed_family speed_family;
  hyperbolic_maxwell_3d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_maxwell_3d_hll_y_left_fluctuation(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_3d_hll_speed_family speed_family;
  hyperbolic_maxwell_3d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_maxwell_3d_hll_z_left_fluctuation(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_3d_hll_speed_family speed_family;
  hyperbolic_maxwell_3d_hll_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_maxwell_3d_hll_x_right_fluctuation(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_3d_hll_speed_family speed_family;
  hyperbolic_maxwell_3d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_maxwell_3d_hll_y_right_fluctuation(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_3d_hll_speed_family speed_family;
  hyperbolic_maxwell_3d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_maxwell_3d_hll_z_right_fluctuation(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_maxwell_3d_hll_wave_family wave_family;
  hyperbolic_maxwell_3d_hll_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_maxwell_3d_hll_speed_family speed_family;
  hyperbolic_maxwell_3d_hll_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline hyperbolic_maxwell_3d_hll_fluctuations_3D
create_left_fluctuations()
{
  hyperbolic_maxwell_3d_hll_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_maxwell_3d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = hyperbolic_maxwell_3d_hll_y_left_fluctuation;
  left_fluctuations.z_fluctuation = hyperbolic_maxwell_3d_hll_z_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_maxwell_3d_hll_fluctuations_3D
create_right_fluctuations()
{
  hyperbolic_maxwell_3d_hll_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_maxwell_3d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = hyperbolic_maxwell_3d_hll_y_right_fluctuation;
  right_fluctuations.z_fluctuation = hyperbolic_maxwell_3d_hll_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_maxwell_3d_hll_x_left_fluctuations_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_3d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_maxwell_3d_hll_y_left_fluctuations_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_3d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_maxwell_3d_hll_z_left_fluctuations_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_3d_hll_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_maxwell_3d_hll_x_right_fluctuations_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_3d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_maxwell_3d_hll_y_right_fluctuations_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_3d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_maxwell_3d_hll_z_right_fluctuations_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_3d_hll_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_maxwell_3d_hll_x_fluctuations_valid(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_flux left_flux;
  hyperbolic_maxwell_3d_x_flux(C_L, P, U_L, &left_flux);

  hyperbolic_maxwell_3d_flux right_flux;
  hyperbolic_maxwell_3d_x_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_maxwell_3d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_3d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_maxwell_3d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_3d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_maxwell_3d_hll_y_fluctuations_valid(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_flux left_flux;
  hyperbolic_maxwell_3d_y_flux(C_L, P, U_L, &left_flux);

  hyperbolic_maxwell_3d_flux right_flux;
  hyperbolic_maxwell_3d_y_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_maxwell_3d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_3d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_maxwell_3d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_3d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_maxwell_3d_hll_z_fluctuations_valid(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C_R,
  const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U_R, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_flux left_flux;
  hyperbolic_maxwell_3d_z_flux(C_L, P, U_L, &left_flux);

  hyperbolic_maxwell_3d_flux right_flux;
  hyperbolic_maxwell_3d_z_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double phi_flux_jump = right_flux.flux_phi - left_flux.flux_phi;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_maxwell_3d_hll_fluctuation left_fluctuation;
  hyperbolic_maxwell_3d_hll_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_maxwell_3d_hll_fluctuation right_fluctuation;
  hyperbolic_maxwell_3d_hll_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double reconstruction_Ex;
  double reconstruction_Ey;
  double reconstruction_Ez;
  double reconstruction_Bx;
  double reconstruction_By;
  double reconstruction_Bz;
  double reconstruction_phi;
  double reconstruction_psi;
} hyperbolic_maxwell_3d_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *reconstruction);
  void (*z_reconstruction)(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_coordinates *C_R,
    const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
    const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *reconstruction);
} hyperbolic_maxwell_3d_minmod_reconstruction_3D;

static inline void
hyperbolic_maxwell_3d_minmod_x_left_reconstruction(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C,
  const hyperbolic_maxwell_3d_coordinates *C_R, const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez = U->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double phi_L = U_L->phi;
  double phi = U->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
  left_reconstruction->reconstruction_Ez = (Ez - (0.5 * (fmax(0.0, fmin((Ez - Ez_L), (Ez_R - Ez))) + fmin(0.0, fmax((Ez
    - Ez_L), (Ez_R - Ez))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_phi = (phi - (0.5 * (fmax(0.0, fmin((phi - phi_L), (phi_R - phi))) + fmin(0.0,
    fmax((phi - phi_L), (phi_R - phi))))));
  left_reconstruction->reconstruction_psi = (psi - (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_maxwell_3d_minmod_y_left_reconstruction(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C,
  const hyperbolic_maxwell_3d_coordinates *C_R, const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez = U->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double phi_L = U_L->phi;
  double phi = U->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
  left_reconstruction->reconstruction_Ez = (Ez - (0.5 * (fmax(0.0, fmin((Ez - Ez_L), (Ez_R - Ez))) + fmin(0.0, fmax((Ez
    - Ez_L), (Ez_R - Ez))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_phi = (phi - (0.5 * (fmax(0.0, fmin((phi - phi_L), (phi_R - phi))) + fmin(0.0,
    fmax((phi - phi_L), (phi_R - phi))))));
  left_reconstruction->reconstruction_psi = (psi - (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_maxwell_3d_minmod_z_left_reconstruction(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C,
  const hyperbolic_maxwell_3d_coordinates *C_R, const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez = U->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double phi_L = U_L->phi;
  double phi = U->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  left_reconstruction->reconstruction_Ex = (Ex - (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  left_reconstruction->reconstruction_Ey = (Ey - (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
  left_reconstruction->reconstruction_Ez = (Ez - (0.5 * (fmax(0.0, fmin((Ez - Ez_L), (Ez_R - Ez))) + fmin(0.0, fmax((Ez
    - Ez_L), (Ez_R - Ez))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_phi = (phi - (0.5 * (fmax(0.0, fmin((phi - phi_L), (phi_R - phi))) + fmin(0.0,
    fmax((phi - phi_L), (phi_R - phi))))));
  left_reconstruction->reconstruction_psi = (psi - (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_maxwell_3d_minmod_x_right_reconstruction(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C,
  const hyperbolic_maxwell_3d_coordinates *C_R, const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez = U->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double phi_L = U_L->phi;
  double phi = U->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
  right_reconstruction->reconstruction_Ez = (Ez + (0.5 * (fmax(0.0, fmin((Ez - Ez_L), (Ez_R - Ez))) + fmin(0.0, fmax((Ez
    - Ez_L), (Ez_R - Ez))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_phi = (phi + (0.5 * (fmax(0.0, fmin((phi - phi_L), (phi_R - phi))) + fmin(0.0,
    fmax((phi - phi_L), (phi_R - phi))))));
  right_reconstruction->reconstruction_psi = (psi + (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_maxwell_3d_minmod_y_right_reconstruction(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C,
  const hyperbolic_maxwell_3d_coordinates *C_R, const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez = U->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double phi_L = U_L->phi;
  double phi = U->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
  right_reconstruction->reconstruction_Ez = (Ez + (0.5 * (fmax(0.0, fmin((Ez - Ez_L), (Ez_R - Ez))) + fmin(0.0, fmax((Ez
    - Ez_L), (Ez_R - Ez))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_phi = (phi + (0.5 * (fmax(0.0, fmin((phi - phi_L), (phi_R - phi))) + fmin(0.0,
    fmax((phi - phi_L), (phi_R - phi))))));
  right_reconstruction->reconstruction_psi = (psi + (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_maxwell_3d_minmod_z_right_reconstruction(const hyperbolic_maxwell_3d_coordinates *C_L, const hyperbolic_maxwell_3d_coordinates *C,
  const hyperbolic_maxwell_3d_coordinates *C_R, const hyperbolic_maxwell_3d_state *U_L, const hyperbolic_maxwell_3d_state *U, const hyperbolic_maxwell_3d_state *U_R,
  const hyperbolic_maxwell_3d_parameters *P, hyperbolic_maxwell_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double Ex_L = U_L->Ex;
  double Ex = U->Ex;
  double Ex_R = U_R->Ex;
  double Ey_L = U_L->Ey;
  double Ey = U->Ey;
  double Ey_R = U_R->Ey;
  double Ez_L = U_L->Ez;
  double Ez = U->Ez;
  double Ez_R = U_R->Ez;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double phi_L = U_L->phi;
  double phi = U->phi;
  double phi_R = U_R->phi;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double c = P->c;
  double chi = P->chi;
  double gamma = P->gamma;

  right_reconstruction->reconstruction_Ex = (Ex + (0.5 * (fmax(0.0, fmin((Ex - Ex_L), (Ex_R - Ex))) + fmin(0.0, fmax((Ex
    - Ex_L), (Ex_R - Ex))))));
  right_reconstruction->reconstruction_Ey = (Ey + (0.5 * (fmax(0.0, fmin((Ey - Ey_L), (Ey_R - Ey))) + fmin(0.0, fmax((Ey
    - Ey_L), (Ey_R - Ey))))));
  right_reconstruction->reconstruction_Ez = (Ez + (0.5 * (fmax(0.0, fmin((Ez - Ez_L), (Ez_R - Ez))) + fmin(0.0, fmax((Ez
    - Ez_L), (Ez_R - Ez))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_phi = (phi + (0.5 * (fmax(0.0, fmin((phi - phi_L), (phi_R - phi))) + fmin(0.0,
    fmax((phi - phi_L), (phi_R - phi))))));
  right_reconstruction->reconstruction_psi = (psi + (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline hyperbolic_maxwell_3d_minmod_reconstruction_3D
create_left_reconstruction()
{
  hyperbolic_maxwell_3d_minmod_reconstruction_3D left_reconstruction;

  left_reconstruction.x_reconstruction = hyperbolic_maxwell_3d_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = hyperbolic_maxwell_3d_minmod_y_left_reconstruction;
  left_reconstruction.z_reconstruction = hyperbolic_maxwell_3d_minmod_z_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_maxwell_3d_minmod_reconstruction_3D
create_right_reconstruction()
{
  hyperbolic_maxwell_3d_minmod_reconstruction_3D right_reconstruction;

  right_reconstruction.x_reconstruction = hyperbolic_maxwell_3d_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = hyperbolic_maxwell_3d_minmod_y_right_reconstruction;
  right_reconstruction.z_reconstruction = hyperbolic_maxwell_3d_minmod_z_right_reconstruction;

  return right_reconstruction;
}

static inline bool
hyperbolic_maxwell_3d_minmod_x_left_reconstruction_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_minmod_reconstruction left_reconstruction;
  hyperbolic_maxwell_3d_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;
  double Ez_left_reconstruction = left_reconstruction.reconstruction_Ez;
  double Ez = U->Ez;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double phi_left_reconstruction = left_reconstruction.reconstruction_phi;
  double phi = U->phi;
  double psi_left_reconstruction = left_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(Ex_left_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_left_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_left_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) &&
    (fabs(phi_left_reconstruction - phi) < 1.0e-8) && (fabs(psi_left_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_3d_minmod_y_left_reconstruction_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_minmod_reconstruction left_reconstruction;
  hyperbolic_maxwell_3d_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;
  double Ez_left_reconstruction = left_reconstruction.reconstruction_Ez;
  double Ez = U->Ez;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double phi_left_reconstruction = left_reconstruction.reconstruction_phi;
  double phi = U->phi;
  double psi_left_reconstruction = left_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(Ex_left_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_left_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_left_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) &&
    (fabs(phi_left_reconstruction - phi) < 1.0e-8) && (fabs(psi_left_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_3d_minmod_z_left_reconstruction_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_minmod_reconstruction left_reconstruction;
  hyperbolic_maxwell_3d_minmod_z_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double Ex_left_reconstruction = left_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_left_reconstruction = left_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;
  double Ez_left_reconstruction = left_reconstruction.reconstruction_Ez;
  double Ez = U->Ez;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double phi_left_reconstruction = left_reconstruction.reconstruction_phi;
  double phi = U->phi;
  double psi_left_reconstruction = left_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(Ex_left_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_left_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_left_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) &&
    (fabs(phi_left_reconstruction - phi) < 1.0e-8) && (fabs(psi_left_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_3d_minmod_x_right_reconstruction_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_minmod_reconstruction right_reconstruction;
  hyperbolic_maxwell_3d_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;
  double Ez_right_reconstruction = right_reconstruction.reconstruction_Ez;
  double Ez = U->Ez;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double phi_right_reconstruction = right_reconstruction.reconstruction_phi;
  double phi = U->phi;
  double psi_right_reconstruction = right_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(Ex_right_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_right_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_right_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) &&
    (fabs(phi_right_reconstruction - phi) < 1.0e-8) && (fabs(psi_right_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_3d_minmod_y_right_reconstruction_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_minmod_reconstruction right_reconstruction;
  hyperbolic_maxwell_3d_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;
  double Ez_right_reconstruction = right_reconstruction.reconstruction_Ez;
  double Ez = U->Ez;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double phi_right_reconstruction = right_reconstruction.reconstruction_phi;
  double phi = U->phi;
  double psi_right_reconstruction = right_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(Ex_right_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_right_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_right_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) &&
    (fabs(phi_right_reconstruction - phi) < 1.0e-8) && (fabs(psi_right_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_maxwell_3d_minmod_z_right_reconstruction_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_minmod_reconstruction right_reconstruction;
  hyperbolic_maxwell_3d_minmod_z_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double Ex_right_reconstruction = right_reconstruction.reconstruction_Ex;
  double Ex = U->Ex;
  double Ey_right_reconstruction = right_reconstruction.reconstruction_Ey;
  double Ey = U->Ey;
  double Ez_right_reconstruction = right_reconstruction.reconstruction_Ez;
  double Ez = U->Ez;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double phi_right_reconstruction = right_reconstruction.reconstruction_phi;
  double phi = U->phi;
  double psi_right_reconstruction = right_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(Ex_right_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_right_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_right_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) &&
    (fabs(phi_right_reconstruction - phi) < 1.0e-8) && (fabs(psi_right_reconstruction - psi) < 1.0e-8));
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
} hyperbolic_maxwell_3d_ssp_rk3_stage;

typedef struct {
  hyperbolic_maxwell_3d_ssp_rk3_stage stage1;
  hyperbolic_maxwell_3d_ssp_rk3_stage stage2;
  hyperbolic_maxwell_3d_ssp_rk3_stage stage3;
} hyperbolic_maxwell_3d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
    const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
    const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
    const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
    hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
    const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
    const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
    const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
    hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family);
  void (*z_stage_family)(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
    const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
    const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
    const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
    hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
    const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
    const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
    const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
    hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family);
} hyperbolic_maxwell_3d_ssp_rk3_stages_3D;

static inline void
hyperbolic_maxwell_3d_ssp_rk3_x_stage_family(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
  const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
  const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
  const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
  hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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
hyperbolic_maxwell_3d_ssp_rk3_y_stage_family(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
  const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
  const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
  const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
  hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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
hyperbolic_maxwell_3d_ssp_rk3_z_stage_family(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
  const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
  const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
  const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
  hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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
hyperbolic_maxwell_3d_ssp_rk3_source_stage_family(const hyperbolic_maxwell_3d_coordinates *C0, const hyperbolic_maxwell_3d_coordinates *C1,
  const hyperbolic_maxwell_3d_coordinates *C2, const hyperbolic_maxwell_3d_state *U0, const hyperbolic_maxwell_3d_state *U1,
  const hyperbolic_maxwell_3d_state *U2, const hyperbolic_maxwell_3d_state *U0_RHS, const hyperbolic_maxwell_3d_state *U1_RHS,
  const hyperbolic_maxwell_3d_state *U2_RHS, const hyperbolic_maxwell_3d_parameters *P, const double dt,
  hyperbolic_maxwell_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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

static inline hyperbolic_maxwell_3d_ssp_rk3_stages_3D
create_stages()
{
  hyperbolic_maxwell_3d_ssp_rk3_stages_3D stages;

  stages.x_stage_family = hyperbolic_maxwell_3d_ssp_rk3_x_stage_family;
  stages.y_stage_family = hyperbolic_maxwell_3d_ssp_rk3_y_stage_family;
  stages.z_stage_family = hyperbolic_maxwell_3d_ssp_rk3_z_stage_family;
  stages.source_stage_family = hyperbolic_maxwell_3d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
hyperbolic_maxwell_3d_ssp_rk3_x_stages_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_state *U_RHS, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_3d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_maxwell_3d_ssp_rk3_y_stages_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_state *U_RHS, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_3d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_maxwell_3d_ssp_rk3_z_stages_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_state *U_RHS, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_3d_ssp_rk3_z_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_maxwell_3d_ssp_rk3_source_stages_consistent(const hyperbolic_maxwell_3d_coordinates *C, const hyperbolic_maxwell_3d_state *U,
  const hyperbolic_maxwell_3d_state *U_RHS, const hyperbolic_maxwell_3d_parameters *P)
{
  hyperbolic_maxwell_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_maxwell_3d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
                    