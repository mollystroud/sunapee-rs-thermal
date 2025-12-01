# Set up all NEON lake bboxes
# get bboxes
sunapee_bbox <- c(xmin = -72.0714, 
                      ymin = 43.3212, 
                      xmax = -72.0300, 
                      ymax = 43.43008)

# convert the bounding boxes to the correct UTM projection
# check your UTM zone: https://mangomap.com/robertyoung/maps/69585/what-utm-zone-am-i-in-#
# get your EPSG: https://epsg.io/
sunapee_box_utm <- sf::st_bbox(
  sf::st_transform(sf::st_as_sfc(sf::st_bbox(sunapee_bbox, 
                                             crs = "EPSG:4326")), "EPSG:32618"))

# center most point(s) of water bodies, to avoid mixed pixel issues with thermal
sunapee_points <- data.frame(x = c(491100, 490620), y = c(5222930, 5222770))
sunapee_points <- st_as_sf(
  sunapee_points,
  coords = c("x", "y"),   # change to your column names
  crs = st_crs(sunapee_box_utm)    # match raster CRS!
)
