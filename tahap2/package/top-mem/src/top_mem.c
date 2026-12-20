#include <linux/module.h>
#include <linux/proc_fs.h>
#include <linux/seq_file.h>
#include <linux/sched/signal.h>
#include <linux/mm.h>
#include <linux/slab.h>

#define TOKEN "Kelompok1-IK25B-001"

static int topn = 5;
module_param(topn, int, 0444);

struct ent { pid_t pid; unsigned long rss; char comm[TASK_COMM_LEN]; };

static int top_show(struct seq_file *m, void *v)
{
    struct ent *top;
    struct task_struct *p;
    int cnt = 0, i, j;

    top = kcalloc(topn, sizeof(*top), GFP_KERNEL);
    if (!top)
        return -ENOMEM;

    rcu_read_lock();
    for_each_process(p) {
        unsigned long rss = 0;

        task_lock(p);
        if (p->mm)
            rss = get_mm_rss(p->mm);
        task_unlock(p);
        if (!rss)
            continue;

        for (i = 0; i < cnt && top[i].rss >= rss; i++)
            ;
        if (i >= topn)
            continue;
        if (cnt < topn)
            cnt++;
        for (j = cnt - 1; j > i; j--)
            top[j] = top[j - 1];
        top[i].pid = p->pid;
        top[i].rss = rss;
        get_task_comm(top[i].comm, p);
    }
    rcu_read_unlock();

    seq_printf(m, "[%s] %d proses dengan memori terbesar\n", TOKEN, topn);
    for (i = 0; i < cnt; i++)
        seq_printf(m, "%d. PID %d  %-16s %lu KB\n", i + 1, top[i].pid,
                   top[i].comm, top[i].rss * (PAGE_SIZE / 1024));
    kfree(top);
    return 0;
}

static int top_open(struct inode *inode, struct file *file)
{
    return single_open(file, top_show, NULL);
}

static const struct proc_ops top_ops = {
    .proc_open    = top_open,
    .proc_read    = seq_read,
    .proc_lseek   = seq_lseek,
    .proc_release = single_release,
};

static int __init top_init(void)
{
    if (topn < 1)
        topn = 1;
    if (!proc_create("top_mem", 0444, NULL, &top_ops))
        return -ENOMEM;
    pr_info("top_mem: dimuat, token %s\n", TOKEN);
    return 0;
}

static void __exit top_exit(void)
{
    remove_proc_entry("top_mem", NULL);
    pr_info("top_mem: dicabut\n");
}

module_init(top_init);
module_exit(top_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Top-N proses berdasarkan memori - Kaiju Kelompok 1");
