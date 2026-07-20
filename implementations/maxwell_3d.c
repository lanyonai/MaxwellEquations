#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double z;
} maxwell_3d_coordinates;

typedef struct {
  double Ex;
  double Ey;
  double Ez;
  double Bx;
  double By;
  double Bz;
} maxwell_3d_state;

static inline bool
maxwell_3d_state_valid(const maxwell_3d_state *U)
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
} maxwell_3d_parameters;

static inline bool
maxwell_3d_parameters_valid(const maxwell_3d_parameters *P)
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
} maxwell_3d_flux;

typedef struct {
  void (*x_flux)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_flux *flux);
  void (*y_flux)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_flux *flux);
  void (*z_flux)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_flux *flux);
} maxwell_3d_fluxes_3D;

static inline void
maxwell_3d_x_flux(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  flux->flux_Ex = 0.0;
  flux->flux_Ey = ((c * c) * Bz);
  flux->flux_Ez = -(((c * c) * By));
  flux->flux_Bx = 0.0;
  flux->flux_By = -(Ez);
  flux->flux_Bz = Ey;
}

static inline void
maxwell_3d_y_flux(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  flux->flux_Ex = -(((c * c) * Bz));
  flux->flux_Ey = 0.0;
  flux->flux_Ez = ((c * c) * Bx);
  flux->flux_Bx = Ez;
  flux->flux_By = 0.0;
  flux->flux_Bz = -(Ex);
}

static inline void
maxwell_3d_z_flux(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  flux->flux_Ex = ((c * c) * By);
  flux->flux_Ey = -(((c * c) * Bx));
  flux->flux_Ez = 0.0;
  flux->flux_Bx = -(Ey);
  flux->flux_By = Ex;
  flux->flux_Bz = 0.0;
}

static inline maxwell_3d_fluxes_3D
create_fluxes()
{
  maxwell_3d_fluxes_3D fluxes;

  fluxes.x_flux = maxwell_3d_x_flux;
  fluxes.y_flux = maxwell_3d_y_flux;
  fluxes.z_flux = maxwell_3d_z_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
} maxwell_3d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_wavespeed *wavespeed);
  void (*y_wavespeed)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_wavespeed *wavespeed);
  void (*z_wavespeed)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_wavespeed *wavespeed);
} maxwell_3d_wavespeed_estimate_3D;

static inline void
maxwell_3d_x_wavespeed(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  wavespeed->mu1 = -(c);
  wavespeed->mu2 = -(c);
  wavespeed->mu3 = c;
  wavespeed->mu4 = c;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
}

static inline void
maxwell_3d_y_wavespeed(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  wavespeed->mu1 = -(c);
  wavespeed->mu2 = -(c);
  wavespeed->mu3 = c;
  wavespeed->mu4 = c;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
}

static inline void
maxwell_3d_z_wavespeed(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double c = P->c;
  double Ex = U->Ex;
  double Ey = U->Ey;
  double Ez = U->Ez;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;

  wavespeed->mu1 = -(c);
  wavespeed->mu2 = -(c);
  wavespeed->mu3 = c;
  wavespeed->mu4 = c;
  wavespeed->mu5 = 0.0;
  wavespeed->mu6 = 0.0;
}

static inline maxwell_3d_wavespeed_estimate_3D
create_wavespeeds()
{
  maxwell_3d_wavespeed_estimate_3D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = maxwell_3d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = maxwell_3d_y_wavespeed;
  wavespeed_estimate.z_wavespeed = maxwell_3d_z_wavespeed;
  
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
  double Ex_z;
  double Ey_z;
  double Ez_z;
  double Bx_z;
  double By_z;
  double Bz_z;
} maxwell_3d_gradient;

typedef struct {
  double diffusive_flux_Ex;
  double diffusive_flux_Ey;
  double diffusive_flux_Ez;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
} maxwell_3d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_gradient *DU, maxwell_3d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_gradient *DU, maxwell_3d_diffusive_flux *flux);
  void (*z_diffusive_flux)(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
    const maxwell_3d_state *U, maxwell_3d_gradient *DU, maxwell_3d_diffusive_flux *flux);
} maxwell_3d_diffusive_fluxes_3D;

static inline void
maxwell_3d_x_diffusive_flux(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_gradient *DU, maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Ex_z = DU->Ex_z;
  double Ey_z = DU->Ey_z;
  double Ez_z = DU->Ez_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;

  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
}

static inline void
maxwell_3d_y_diffusive_flux(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_gradient *DU, maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Ex_z = DU->Ex_z;
  double Ey_z = DU->Ey_z;
  double Ez_z = DU->Ez_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;

  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
}

static inline void
maxwell_3d_z_diffusive_flux(const maxwell_3d_coordinates *C, const maxwell_3d_parameters *P,
  const maxwell_3d_state *U, maxwell_3d_gradient *DU, maxwell_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double Ex_z = DU->Ex_z;
  double Ey_z = DU->Ey_z;
  double Ez_z = DU->Ez_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;

  diffusive_flux->diffusive_flux_Ex = 0.0;
  diffusive_flux->diffusive_flux_Ey = 0.0;
  diffusive_flux->diffusive_flux_Ez = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
}

static inline maxwell_3d_diffusive_fluxes_3D
create_diffusive_fluxes()
{
  maxwell_3d_diffusive_fluxes_3D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = maxwell_3d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = maxwell_3d_y_diffusive_flux;
  diffusive_fluxes.z_diffusive_flux = maxwell_3d_z_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double wave_Ex;
  double wave_Ey;
  double wave_Ez;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
} maxwell_3d_lax_friedrichs_wave;

typedef struct {
  maxwell_3d_lax_friedrichs_wave wave1;
  maxwell_3d_lax_friedrichs_wave wave2;
} maxwell_3d_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_wave_family *wave_family);
  void (*z_wave_family)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_wave_family *wave_family);
} maxwell_3d_lax_friedrichs_waves_3D;

static inline void
maxwell_3d_lax_friedrichs_x_wave_family(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_wave_family *wave_family)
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
  double c = P->c;

  wave_family->wave1.wave_Ex = (0.5 * ((Ex_R - Ex_L) - ((0.0 - 0.0) / fabs(c))));
  wave_family->wave1.wave_Ey = (0.5 * ((Ey_R - Ey_L) - ((((c * c) * Bz_R) - ((c * c) * Bz_L)) / fabs(c))));
  wave_family->wave1.wave_Ez = (0.5 * ((Ez_R - Ez_L) - ((-(((c * c) * By_R)) - -(((c * c) * By_L))) / fabs(c))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((0.0 - 0.0) / fabs(c))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((-(Ez_R) - -(Ez_L)) / fabs(c))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((Ey_R - Ey_L) / fabs(c))));

  wave_family->wave2.wave_Ex = (0.5 * ((Ex_R - Ex_L) + ((0.0 - 0.0) / fabs(c))));
  wave_family->wave2.wave_Ey = (0.5 * ((Ey_R - Ey_L) + ((((c * c) * Bz_R) - ((c * c) * Bz_L)) / fabs(c))));
  wave_family->wave2.wave_Ez = (0.5 * ((Ez_R - Ez_L) + ((-(((c * c) * By_R)) - -(((c * c) * By_L))) / fabs(c))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((0.0 - 0.0) / fabs(c))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((-(Ez_R) - -(Ez_L)) / fabs(c))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((Ey_R - Ey_L) / fabs(c))));
}

static inline void
maxwell_3d_lax_friedrichs_y_wave_family(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_wave_family *wave_family)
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
  double c = P->c;

  wave_family->wave1.wave_Ex = (0.5 * ((Ex_R - Ex_L) - ((-(((c * c) * Bz_R)) - -(((c * c) * Bz_L))) / fabs(c))));
  wave_family->wave1.wave_Ey = (0.5 * ((Ey_R - Ey_L) - ((0.0 - 0.0) / fabs(c))));
  wave_family->wave1.wave_Ez = (0.5 * ((Ez_R - Ez_L) - ((((c * c) * Bx_R) - ((c * c) * Bx_L)) / fabs(c))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((Ez_R - Ez_L) / fabs(c))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((0.0 - 0.0) / fabs(c))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((-(Ex_R) - -(Ex_L)) / fabs(c))));

  wave_family->wave2.wave_Ex = (0.5 * ((Ex_R - Ex_L) + ((-(((c * c) * Bz_R)) - -(((c * c) * Bz_L))) / fabs(c))));
  wave_family->wave2.wave_Ey = (0.5 * ((Ey_R - Ey_L) + ((0.0 - 0.0) / fabs(c))));
  wave_family->wave2.wave_Ez = (0.5 * ((Ez_R - Ez_L) + ((((c * c) * Bx_R) - ((c * c) * Bx_L)) / fabs(c))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((Ez_R - Ez_L) / fabs(c))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((0.0 - 0.0) / fabs(c))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((-(Ex_R) - -(Ex_L)) / fabs(c))));
}

static inline void
maxwell_3d_lax_friedrichs_z_wave_family(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_wave_family *wave_family)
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
  double c = P->c;

  wave_family->wave1.wave_Ex = (0.5 * ((Ex_R - Ex_L) - ((((c * c) * By_R) - ((c * c) * By_L)) / fabs(c))));
  wave_family->wave1.wave_Ey = (0.5 * ((Ey_R - Ey_L) - ((-(((c * c) * Bx_R)) - -(((c * c) * Bx_L))) / fabs(c))));
  wave_family->wave1.wave_Ez = (0.5 * ((Ez_R - Ez_L) - ((0.0 - 0.0) / fabs(c))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((-(Ey_R) - -(Ey_L)) / fabs(c))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((Ex_R - Ex_L) / fabs(c))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((0.0 - 0.0) / fabs(c))));

  wave_family->wave2.wave_Ex = (0.5 * ((Ex_R - Ex_L) + ((((c * c) * By_R) - ((c * c) * By_L)) / fabs(c))));
  wave_family->wave2.wave_Ey = (0.5 * ((Ey_R - Ey_L) + ((-(((c * c) * Bx_R)) - -(((c * c) * Bx_L))) / fabs(c))));
  wave_family->wave2.wave_Ez = (0.5 * ((Ez_R - Ez_L) + ((0.0 - 0.0) / fabs(c))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((-(Ey_R) - -(Ey_L)) / fabs(c))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((Ex_R - Ex_L) / fabs(c))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((0.0 - 0.0) / fabs(c))));
}

static inline maxwell_3d_lax_friedrichs_waves_3D
create_waves()
{
  maxwell_3d_lax_friedrichs_waves_3D waves;

  waves.x_wave_family = maxwell_3d_lax_friedrichs_x_wave_family;
  waves.y_wave_family = maxwell_3d_lax_friedrichs_y_wave_family;
  waves.z_wave_family = maxwell_3d_lax_friedrichs_z_wave_family;
  
  return waves;
}

static inline bool
maxwell_3d_lax_friedrichs_x_waves_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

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
maxwell_3d_lax_friedrichs_y_waves_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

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
maxwell_3d_lax_friedrichs_z_waves_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_z_wave_family(C, C, U, U, P, &wave_family);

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
maxwell_3d_lax_friedrichs_x_waves_valid(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R, const maxwell_3d_parameters *P)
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

  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
maxwell_3d_lax_friedrichs_y_waves_valid(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R, const maxwell_3d_parameters *P)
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

  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
maxwell_3d_lax_friedrichs_z_waves_valid(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R, const maxwell_3d_parameters *P)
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

  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} maxwell_3d_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_speed_family *speed_family);
  void (*z_speed_family)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_speed_family *speed_family);
} maxwell_3d_lax_friedrichs_speeds_3D;

static inline void
maxwell_3d_lax_friedrichs_x_speed_family(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_speed_family *speed_family)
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
  double c = P->c;

  speed_family->speed1 = -(fabs(c));
  speed_family->speed2 = fabs(c);
}

static inline void
maxwell_3d_lax_friedrichs_y_speed_family(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_speed_family *speed_family)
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
  double c = P->c;

  speed_family->speed1 = -(fabs(c));
  speed_family->speed2 = fabs(c);
}

static inline void
maxwell_3d_lax_friedrichs_z_speed_family(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_speed_family *speed_family)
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
  double c = P->c;

  speed_family->speed1 = -(fabs(c));
  speed_family->speed2 = fabs(c);
}

static inline maxwell_3d_lax_friedrichs_speeds_3D
create_speeds()
{
  maxwell_3d_lax_friedrichs_speeds_3D speeds;

  speeds.x_speed_family = maxwell_3d_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = maxwell_3d_lax_friedrichs_y_speed_family;
  speeds.z_speed_family = maxwell_3d_lax_friedrichs_z_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_Ex;
  double fluctuation_Ey;
  double fluctuation_Ez;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
} maxwell_3d_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*z_fluctuation)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *fluctuation);
} maxwell_3d_lax_friedrichs_fluctuations_3D;

static inline void
maxwell_3d_lax_friedrichs_x_left_fluctuation(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_3d_lax_friedrichs_speed_family speed_family;
  maxwell_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_3d_lax_friedrichs_y_left_fluctuation(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_3d_lax_friedrichs_speed_family speed_family;
  maxwell_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_3d_lax_friedrichs_z_left_fluctuation(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_3d_lax_friedrichs_speed_family speed_family;
  maxwell_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_3d_lax_friedrichs_x_right_fluctuation(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_3d_lax_friedrichs_speed_family speed_family;
  maxwell_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_3d_lax_friedrichs_y_right_fluctuation(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_3d_lax_friedrichs_speed_family speed_family;
  maxwell_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
maxwell_3d_lax_friedrichs_z_right_fluctuation(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  maxwell_3d_lax_friedrichs_wave_family wave_family;
  maxwell_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  maxwell_3d_lax_friedrichs_speed_family speed_family;
  maxwell_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline maxwell_3d_lax_friedrichs_fluctuations_3D
create_left_fluctuations()
{
  maxwell_3d_lax_friedrichs_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = maxwell_3d_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = maxwell_3d_lax_friedrichs_y_left_fluctuation;
  left_fluctuations.z_fluctuation = maxwell_3d_lax_friedrichs_z_left_fluctuation;

  return left_fluctuations;
}

static inline maxwell_3d_lax_friedrichs_fluctuations_3D
create_right_fluctuations()
{
  maxwell_3d_lax_friedrichs_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = maxwell_3d_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = maxwell_3d_lax_friedrichs_y_right_fluctuation;
  right_fluctuations.z_fluctuation = maxwell_3d_lax_friedrichs_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
maxwell_3d_lax_friedrichs_x_left_fluctuations_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  maxwell_3d_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
maxwell_3d_lax_friedrichs_y_left_fluctuations_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  maxwell_3d_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
maxwell_3d_lax_friedrichs_z_left_fluctuations_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  maxwell_3d_lax_friedrichs_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
maxwell_3d_lax_friedrichs_x_right_fluctuations_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  maxwell_3d_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
maxwell_3d_lax_friedrichs_y_right_fluctuations_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  maxwell_3d_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
maxwell_3d_lax_friedrichs_z_right_fluctuations_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
  const maxwell_3d_parameters *P)
{
  maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  maxwell_3d_lax_friedrichs_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
maxwell_3d_lax_friedrichs_x_fluctuations_valid(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R, const maxwell_3d_parameters *P)
{
  maxwell_3d_flux left_flux;
  maxwell_3d_x_flux(C_L, P, U_L, &left_flux);

  maxwell_3d_flux right_flux;
  maxwell_3d_x_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;

  maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  maxwell_3d_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  maxwell_3d_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
maxwell_3d_lax_friedrichs_y_fluctuations_valid(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R, const maxwell_3d_parameters *P)
{
  maxwell_3d_flux left_flux;
  maxwell_3d_y_flux(C_L, P, U_L, &left_flux);

  maxwell_3d_flux right_flux;
  maxwell_3d_y_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;

  maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  maxwell_3d_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  maxwell_3d_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
maxwell_3d_lax_friedrichs_z_fluctuations_valid(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C_R,
  const maxwell_3d_state *U_L, const maxwell_3d_state *U_R, const maxwell_3d_parameters *P)
{
  maxwell_3d_flux left_flux;
  maxwell_3d_z_flux(C_L, P, U_L, &left_flux);

  maxwell_3d_flux right_flux;
  maxwell_3d_z_flux(C_R, P, U_R, &right_flux);

  double Ex_flux_jump = right_flux.flux_Ex - left_flux.flux_Ex;
  double Ey_flux_jump = right_flux.flux_Ey - left_flux.flux_Ey;
  double Ez_flux_jump = right_flux.flux_Ez - left_flux.flux_Ez;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;

  maxwell_3d_lax_friedrichs_fluctuation left_fluctuation;
  maxwell_3d_lax_friedrichs_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  maxwell_3d_lax_friedrichs_fluctuation right_fluctuation;
  maxwell_3d_lax_friedrichs_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double reconstruction_Ex;
  double reconstruction_Ey;
  double reconstruction_Ez;
  double reconstruction_Bx;
  double reconstruction_By;
  double reconstruction_Bz;
} maxwell_3d_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *reconstruction);
  void (*z_reconstruction)(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C, const maxwell_3d_coordinates *C_R,
    const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
    const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *reconstruction);
} maxwell_3d_minmod_reconstruction_3D;

static inline void
maxwell_3d_minmod_x_left_reconstruction(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C,
  const maxwell_3d_coordinates *C_R, const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *left_reconstruction)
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
  double c = P->c;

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
}

static inline void
maxwell_3d_minmod_y_left_reconstruction(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C,
  const maxwell_3d_coordinates *C_R, const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *left_reconstruction)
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
  double c = P->c;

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
}

static inline void
maxwell_3d_minmod_z_left_reconstruction(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C,
  const maxwell_3d_coordinates *C_R, const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *left_reconstruction)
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
  double c = P->c;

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
}

static inline void
maxwell_3d_minmod_x_right_reconstruction(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C,
  const maxwell_3d_coordinates *C_R, const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *right_reconstruction)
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
  double c = P->c;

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
}

static inline void
maxwell_3d_minmod_y_right_reconstruction(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C,
  const maxwell_3d_coordinates *C_R, const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *right_reconstruction)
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
  double c = P->c;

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
}

static inline void
maxwell_3d_minmod_z_right_reconstruction(const maxwell_3d_coordinates *C_L, const maxwell_3d_coordinates *C,
  const maxwell_3d_coordinates *C_R, const maxwell_3d_state *U_L, const maxwell_3d_state *U, const maxwell_3d_state *U_R,
  const maxwell_3d_parameters *P, maxwell_3d_minmod_reconstruction *right_reconstruction)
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
  double c = P->c;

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
}

static inline maxwell_3d_minmod_reconstruction_3D
create_left_reconstruction()
{
  maxwell_3d_minmod_reconstruction_3D left_reconstruction;

  left_reconstruction.x_reconstruction = maxwell_3d_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = maxwell_3d_minmod_y_left_reconstruction;
  left_reconstruction.z_reconstruction = maxwell_3d_minmod_z_left_reconstruction;

  return left_reconstruction;
}

static inline maxwell_3d_minmod_reconstruction_3D
create_right_reconstruction()
{
  maxwell_3d_minmod_reconstruction_3D right_reconstruction;

  right_reconstruction.x_reconstruction = maxwell_3d_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = maxwell_3d_minmod_y_right_reconstruction;
  right_reconstruction.z_reconstruction = maxwell_3d_minmod_z_right_reconstruction;

  return right_reconstruction;
}

static inline bool
maxwell_3d_minmod_x_left_reconstruction_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
const maxwell_3d_parameters *P)
{
  maxwell_3d_minmod_reconstruction left_reconstruction;
  maxwell_3d_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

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

  return ((fabs(Ex_left_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_left_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_left_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8));
}

static inline bool
maxwell_3d_minmod_y_left_reconstruction_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
const maxwell_3d_parameters *P)
{
  maxwell_3d_minmod_reconstruction left_reconstruction;
  maxwell_3d_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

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

  return ((fabs(Ex_left_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_left_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_left_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8));
}

static inline bool
maxwell_3d_minmod_z_left_reconstruction_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
const maxwell_3d_parameters *P)
{
  maxwell_3d_minmod_reconstruction left_reconstruction;
  maxwell_3d_minmod_z_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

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

  return ((fabs(Ex_left_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_left_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_left_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_left_reconstruction - By) < 1.0e-8) && (fabs(Bz_left_reconstruction - Bz) < 1.0e-8));
}

static inline bool
maxwell_3d_minmod_x_right_reconstruction_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
const maxwell_3d_parameters *P)
{
  maxwell_3d_minmod_reconstruction right_reconstruction;
  maxwell_3d_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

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

  return ((fabs(Ex_right_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_right_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_right_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8));
}

static inline bool
maxwell_3d_minmod_y_right_reconstruction_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
const maxwell_3d_parameters *P)
{
  maxwell_3d_minmod_reconstruction right_reconstruction;
  maxwell_3d_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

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

  return ((fabs(Ex_right_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_right_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_right_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8));
}

static inline bool
maxwell_3d_minmod_z_right_reconstruction_consistent(const maxwell_3d_coordinates *C, const maxwell_3d_state *U,
const maxwell_3d_parameters *P)
{
  maxwell_3d_minmod_reconstruction right_reconstruction;
  maxwell_3d_minmod_z_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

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

  return ((fabs(Ex_right_reconstruction - Ex) < 1.0e-8) && (fabs(Ey_right_reconstruction - Ey) < 1.0e-8) &&
    (fabs(Ez_right_reconstruction - Ez) < 1.0e-8) && (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) &&
    (fabs(By_right_reconstruction - By) < 1.0e-8) && (fabs(Bz_right_reconstruction - Bz) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                