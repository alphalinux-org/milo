/*
 *  console.c
 *  derived from linux/drivers/video/dummycon.c -- A dummy console driver
 *
 */

#include <linux/types.h>
#include <linux/kdev_t.h>
#include <linux/tty.h>
#include <linux/console.h>
#include <linux/console_struct.h>
#include <linux/vt_kern.h>
#include <linux/init.h>

/*
 *  Dummy console driver
 */

#define DUMMY_COLUMNS	80
#define DUMMY_ROWS	25

struct consw *conswitchp = NULL;

__initfunc(void console_map_init(void))
{
}

__initfunc(static const char *vgacon_startup(void))
{
	return "milo console";
}

static void vgacon_init(struct vc_data *conp, int init)
{
	conp->vc_can_do_color = 1;
	if (init) {
		conp->vc_cols = DUMMY_COLUMNS;
		conp->vc_rows = DUMMY_ROWS;
	} else
		printk("Warning: Unable to resize milo console\n");
//      vc_resize_con(DUMMY_ROWS, DUMMY_COLUMNS, conp->vc_num);
}

static int vgacon_dummy(void)
{
	return 0;
}

/*
 *  The console `switch' structure for the dummy console
 *
 *  Most of the operations are dummies.
 */

struct consw vga_con = {
	vgacon_startup, vgacon_init,
	(void *) vgacon_dummy,	/* con_deinit */
	(void *) vgacon_dummy,	/* con_clear */
	(void *) vgacon_dummy,	/* con_putc */
	(void *) vgacon_dummy,	/* con_putcs */
	(void *) vgacon_dummy,	/* con_cursor */
	(void *) vgacon_dummy,	/* con_scroll */
	(void *) vgacon_dummy,	/* con_bmove */
	(void *) vgacon_dummy,	/* con_switch */
	(void *) vgacon_dummy,	/* con_blank */
	(void *) vgacon_dummy,	/* con_font_op */
	(void *) vgacon_dummy,	/* con_set_palette */
	(void *) vgacon_dummy,	/* con_scrolldelta */
	NULL,			/* con_set_origin */
	NULL,			/* con_save_screen */
};
