cat > "$T/package/top-mem/src/top_mem.c" <<'EOF'
#include <linux/module.h>
#include <linux/proc_fs.h>
#include <linux/seq_file.h>
#include <linux/sched/signal.h>
#include <linux/mm.h>

#define TOKEN "Kelompok1-IK25B-001"
#define N 5

static int top_show(struct seq_file *m, void *v)
{
	struct task_struct *p;
	pid_t used[N] = {0}, best_pid;
	unsigned long best_rss, rss;
	char comm[TASK_COMM_LEN];
	int i, j, skip;

	seq_printf(m, "# %s\n", TOKEN);
	for (i = 0; i < N; i++) {
		best_rss = 0;
		best_pid = 0;
		comm[0] = '\0';
		rcu_read_lock();
		for_each_process(p) {
			skip = 0;
			for (j = 0; j < i; j++)
				if (used[j] == p->pid)
					skip = 1;
			if (skip)
				continue;
			task_lock(p);
			rss = p->mm ? get_mm_rss(p->mm) : 0;
			task_unlock(p);
			if (rss > best_rss) {
				best_rss = rss;
				best_pid = p->pid;
				get_task_comm(comm, p);
			}
		}
		rcu_read_unlock();
		if (!best_pid)
			break;
		used[i] = best_pid;
		seq_printf(m, "%d. pid=%d nama=%s rss=%lu KB\n",
			   i + 1, best_pid, comm,
			   best_rss << (PAGE_SHIFT - 10));
	}
	return 0;
}

static int top_open(struct inode *inode, struct file *file)
{
	return single_open(file, top_show, NULL);
}

static const struct proc_ops top_ops = {
	.proc_open = top_open,
	.proc_read = seq_read,
	.proc_lseek = seq_lseek,
	.proc_release = single_release,
};

static int __init top_init(void)
{
	if (!proc_create("top_mem", 0444, NULL, &top_ops))
		return -ENOMEM;
	pr_info("top_mem: dimuat (%s)\n", TOKEN);
	return 0;
}

static void __exit top_exit(void)
{
	remove_proc_entry("top_mem", NULL);
}

module_init(top_init);
module_exit(top_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("N proses dengan memori terbesar");
EOF
