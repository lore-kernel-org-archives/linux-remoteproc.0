Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652627;
	b=NP328IUa3VXYTwgCMfWAnxXmjBLMEqkEwlLlOSeclCXyl+N4v6XE3oKUFIhMPTxsRWv2
	 V5biz3iHXGeQsnEiQPb//g8d78D2xrziQ/gcmwELDKHQX85Dmu6gH4zHxCmjD1VYYEU5F
	 ZJVgIqxmP6K/NNlZdvRGXFKZtIJMhMSBasZvao30tIHUyMsCMY+NQ51Ln7V43uR9u/uyj
	 iYHoU+eB+v5jtT4hRmuaGM3lzlMMYNnZdZGLzAbDZggEyzGdf3BPcgCZwndFAucHd/mPU
	 OggAi2zkVRFqqE5ooVTKYWpUbc/G1XoeHrjhQJ+E+M5dPa/t4IdpQWKi73BSkUxAykQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WQ3WmpEli2VdaRYqQifGpMnPEmFc3L+npIIUHerCSbA=;
	b=JuPwGKZj+yZMCYiu9gFAd2MQ5FR3aXxk6Lr5GQ3jZ9VLwS8tkVNT1Gb+aslaJ2ENrGDC
	 hErUxwEWwS6QnVHoosJVc/yA/NKo66LXwHXue6PEGLp83t/vBNr5S1qWlT0/NTW6WaAvQ
	 BwS+TD9feMG41u1Y/PgvCQraAnULfheJj+TSm/bbYDnITuIwjl/YfZChBHE0UFywfYpMh
	 ECOAJzRYcCgYEOOPOqSNN14IYay9qRgkxbsB9T5LrngFoCHiL5cLsGDwvabY695xKcVWu
	 MnLRkQPgnev9mUwdXCM0vlOF/+pooCxl8nETVmSqvqk5j4t6Kx5RYJnBzzf0FDbKrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGllGqQn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8E7606A31F;
	Wed, 30 Dec 2026 17:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGllGqQn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B76F1F000C2;
	Wed, 30 Dec 2026 17:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652627;
	bh=WQ3WmpEli2VdaRYqQifGpMnPEmFc3L+npIIUHerCSbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cGllGqQnnUBuu0ModQhWnja18gMILnT7lK1Tlj+wbaO2N2fx/aO/GfyEf7xmWbhHF
	 GgU+9eiEBJJRWH24qu33fMYsWG94w0LWcr6D+X3j92EbZMgJI9O81ZNp/0dTPSo3ha
	 35GqDBE7YKi4JS3Lvul9bNKLlDac17pE16JNMWtg+bwK59Bstnw8F9ouv28foZB1Ri
	 OfTybXtAiNY6269DCV3Y+tqH/2rFSSmbUf33tVBb37L7lT514MScpNOiJBbFCVb6M7
	 gX1kForY0hx29nEUcQ2DuIMFtatamZEBYdte1qodtw+sihYt2JMf4ZLfZtqlF15UXa
	 HLi0gzWBMXGMw==
From: Jakub Kicinski <kuba@kernel.org>
To: loic.poulain@oss.qualcomm.com
Cc: Jakub Kicinski <kuba@kernel.org>,
	andersson@kernel.org,
	mathieu.poirier@linaro.org,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	agross@codeaurora.org,
	stephan@gerhold.net,
	ryazanov.s.a@gmail.com,
	johannes@sipsolutions.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	dmaengine@vger.kernel.org,
	netdev@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
Date: Wed, 30 Dec 2026 09:43:45 -0800
Message-ID: <20261230174345.2788135-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
rpmsg: qcom_smd: Abort blocked senders on edge removal

This commit makes qcom_smd_unregister_edge() close all channels and wake
senders blocked in __qcom_smd_send() before the rpmsg devices are removed.
The aim is to avoid a deadlock where a sender waits for tx fifo space while
holding a client mutex that the client's remove callback also needs.

Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7

> diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
> index 7dbe1c6efe41d..c6f104cf3f5f7 100644
> --- a/drivers/rpmsg/qcom_smd.c
> +++ b/drivers/rpmsg/qcom_smd.c
> @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device *dev, void *data)
>   */
>  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
>  {
> +	struct qcom_smd_channel *channel;
> +	unsigned long flags;
>  	int ret;
>  
>  	disable_irq(edge->irq);
>  	cancel_work_sync(&edge->scan_work);
>  	cancel_work_sync(&edge->state_work);

[Severity: High]
Can the same deadlock still be reached through qcom_channel_state_worker(),
in a way that the new loop below cannot break?

If the remote closes a channel while its tx fifo is still full,
qcom_smd_channel_intr() only updates channel->remote_state. The sender in
__qcom_smd_send() does not look at that field, so it goes back to sleep:

	ret = wait_event_interruptible(channel->fblockread_event,
			       qcom_smd_get_tx_avail(channel) >= tlen ||
			       channel->state != SMD_CHANNEL_OPENED);

The state worker then unregisters the device without closing the local
channel or waking the sender. With a wwan client this looks like:

sender
wwan_port_op_tx()
   mutex_lock(&port->ops_lock)
   __qcom_smd_send()
      sleeps in wait_event_interruptible()

state_work
qcom_channel_state_worker()
   rpmsg_unregister_device()
      rpmsg_wwan_ctrl_remove()
         wwan_remove_port()
            mutex_lock(&port->ops_lock)   <-- blocks

If the edge is unregistered after that, cancel_work_sync(&edge->state_work)
waits for the stuck worker, and the close and wake loop is never reached.

Should the state worker also close the channel and wake senders before
calling rpmsg_unregister_device(), and should qcom_smd_unregister_edge()
abort senders before it waits for state_work?

[Severity: High]
This is a pre-existing issue, but can edge->state_work be queued again after
this cancel_work_sync()?

The child rpmsg devices are still registered here and can still bind to
drivers. If a driver with a callback binds in this window, rpmsg_dev_probe()
calls qcom_smd_announce_create(), which does not depend on the disabled
interrupt:

	kick_state = qcom_smd_channel_intr(channel);
	...
	if (kick_state)
		schedule_work(&channel->edge->state_work);

This happens when the remote state in shared memory differs from the cached
channel->remote_state.

state_work is not cancelled again before qcom_smd_edge_release() calls
kfree(edge). Could qcom_channel_state_worker() then run on a freed edge and
channel list?

Would cancelling state_work again after the children are removed, or
disabling the work item here, close the gap?

>  
> +	/*
> +	 * With the interrupt disabled, senders waiting for tx space will never
> +	 * be woken up. Close the channels and wake them up, so that they bail
> +	 * out instead of blocking the removal of their rpmsg device.
> +	 */
> +	list_for_each_entry(channel, &edge->channels, list) {
> +		spin_lock_irqsave(&channel->tx_lock, flags);
> +		qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);

[Severity: High]
What prevents a channel from going back to SMD_CHANNEL_OPENED between this
loop and the removal of its rpmsg device?

qcom_smd_create_ept() accepts any closed channel and has no check for an edge
being torn down. qcom_smd_channel_open() then relies on channel->remote_state,
which the disabled interrupt no longer refreshes, so both of its waits can
pass immediately on a stale SMD_CHANNEL_OPENED value.

For example, with a wwan port:

  - the loop closes the channel and the sender returns -EPIPE
  - userspace closes and re-opens the port, which reaches
    rpmsg_wwan_ctrl_start()->rpmsg_create_ept()->qcom_smd_create_ept()
  - the channel becomes SMD_CHANNEL_OPENED again
  - blocking writes fill the undrained fifo, and the next one sleeps in
    __qcom_smd_send() with ops_lock held and nothing left to wake it
  - wwan_remove_port() blocks on ops_lock

An open already in flight looks able to do the same. qcom_smd_channel_open()
sets the state without tx_lock, so it can overwrite the close done here:

	qcom_smd_channel_set_state(channel, SMD_CHANNEL_OPENED);

The commit message says that "pending and further sends fail with -EPIPE".
Does that need a persistent edge-going-away indication, checked in the open
and send paths?

[Severity: High]
Can setting SMD_CHANNEL_CLOSED here make a channel look free while an
endpoint still owns it?

channel->qsept and channel->bounce_buffer are still set at this point, and
qcom_smd_create_ept() uses the state as its only busy check:

	if (channel->state != SMD_CHANNEL_CLOSED) {
		dev_err(&rpdev->dev, "channel %s is busy\n", channel->name);
		return NULL;
	}

Until the rpmsg_ctrl child is removed, a process opening an rpmsg char
endpoint that names an already owned channel can pass this check through
rpmsg_eptdev_open(). That overwrites channel->qsept and leaks the owner's
bounce buffer.

If the open fails, the free_ept path in qcom_smd_create_ept() sets
channel->qsept to NULL. If it succeeds, qcom_smd_destroy_ept() sets it to
NULL when the second endpoint is destroyed.

Removal of the original owner then does:

qcom_smd_destroy_ept()
   qcom_smd_channel_close()
      qcom_smd_channel_set_callback()
         struct rpmsg_endpoint *ept = &channel->qsept->ept;
         ...
         ept->cb = cb;

Would this write through the NULL channel->qsept?

> +		spin_unlock_irqrestore(&channel->tx_lock, flags);
> +		wake_up_interruptible_all(&channel->fblockread_event);

[Severity: Low]
This wakeup also reaches pollers on fblockread_event, but should
qcom_smd_poll() take channel->state into account as well?

	if (qcom_smd_get_tx_avail(channel) > 20)
		mask |= EPOLLOUT | EPOLLWRNORM;

Between this loop and the removal of the client device, poll can report
EPOLLOUT for a channel on which __qcom_smd_send() returns -EPIPE. If the fifo
is full, it reports nothing at all.

Would returning EPOLLERR or EPOLLHUP for a closed channel match the send path
better?

[Severity: Critical]
This isn't a bug introduced by this patch, but can pollers still be
registered on channel->fblockread_event when the channel is freed?

qcom_smd_poll() registers them on a waitqueue embedded in struct
qcom_smd_channel:

	poll_wait(filp, &channel->fblockread_event, wait);

The wakeup here notifies pollers but does not detach them. An open rpmsg char
or wwan port file does not appear to keep the edge alive, so with such a file
in an epoll set:

qcom_smd_unregister_edge()
   device_unregister(&edge->dev)
      qcom_smd_edge_release()
         kfree(channel)

later, on close() or EPOLL_CTL_DEL:
ep_remove_wait_queue()
   remove_wait_queue(whead, &pwq->wait)   <-- whead is in the freed channel

Does the waitqueue need a lifetime tied to the open file, or a POLLFREE
handshake with an RCU-deferred free?

[Severity: Low]
This is a pre-existing issue, but does the documented blocking behavior of
rpmsg_send() and rpmsg_sendto() match the SMD backend?

The kernel-doc in drivers/rpmsg/rpmsg_core.c says:

 * In case there are no TX buffers available, the function will block until
 * one becomes available, or a timeout of 15 seconds elapses. When the latter
 * happens, -ERESTARTSYS is returned.

Documentation/staging/rpmsg.rst says the same. __qcom_smd_send() uses
wait_event_interruptible() with no timeout, so a sender can wait indefinitely
while the channel stays open and the remote does not drain the fifo.

Should the documentation say the timeout is transport-specific, or should the
backend implement the bound?

> +	}
> +
>  	ret = device_for_each_child(&edge->dev, NULL, qcom_smd_remove_device);

[Severity: Medium]
This is a pre-existing issue, but are the device node references held by the
edge and its rpmsg children leaked on teardown?

qcom_smd_parse_edge() takes a reference that is only dropped on its put_node
error path:

	edge->of_node = of_node_get(node);

qcom_smd_edge_release() frees the edge without a matching of_node_put().

For the children, qcom_smd_match_channel() returns from inside
for_each_available_child_of_node() with a reference held on the child node.
qcom_smd_create_device() stores it in rpdev->dev.of_node, and
qcom_smd_release_device() only does kfree(qsdev).

Each successful register and unregister cycle, such as a remoteproc restart,
would then leak one edge node reference plus one per matched child node.

>  	if (ret)
>  		dev_warn(&edge->dev, "can't remove smd device: %d\n", ret);

The remaining comments are about other functions in drivers/rpmsg/qcom_smd.c
that are not part of this diff.

[Severity: High]
This isn't a bug introduced by this patch, but can qcom_smd_create_ept()
dereference a NULL channel when its wait is interrupted by a signal?

	ret = wait_event_interruptible_timeout(edge->new_channel_event,
			(channel = qcom_smd_find_channel(edge, name)) != NULL,
			HZ);
	if (!ret)
		return NULL;

	if (channel->state != SMD_CHANNEL_CLOSED) {

If a signal arrives before the named channel exists, the macro returns
-ERESTARTSYS with channel == NULL. The !ret check does not catch that, and
channel->state is read next. Opening an rpmsg char endpoint created with a
channel name that does not exist on the edge looks sufficient to get here.

Should the check be ret <= 0?

The two waits in qcom_smd_channel_open() use the same !ret test. Could an
interrupted wait there be treated as a successful handshake, moving the
channel to SMD_CHANNEL_OPENED before the remote is ready?

[Severity: Medium]
This is a pre-existing issue, but does qcom_smd_channel_open() leak
channel->bounce_buffer when the open times out?

out_close_timeout:
	qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
	return -ETIMEDOUT;

The buffer allocated at the top of the function is not freed here. The caller,
qcom_smd_create_ept(), only clears channel->qsept and drops the endpoint.

The next open attempt overwrites the pointer, and qcom_smd_edge_release() does
not free it either.

[Severity: Critical]
This isn't a bug introduced by this patch, but can a packet length supplied by
the remote overflow channel->bounce_buffer from interrupt context?

qcom_smd_channel_intr() stores the length from shared memory in a signed int
and only compares it with avail, which is also an int:

	channel->pkt_size = le32_to_cpu(pktlen);
} else if (channel->pkt_size && avail >= channel->pkt_size) {
	ret = qcom_smd_channel_recv_single(channel);

A length of 0x80000000 or more becomes negative and passes this check.
qcom_smd_channel_recv_single() can then take the bounce buffer path, where the
length is converted to a very large size_t:

	if (tail + channel->pkt_size >= channel->fifo_size) {
		ptr = channel->bounce_buffer;
		len = qcom_smd_channel_peek(channel, ptr, channel->pkt_size);

Positive lengths look affected too. qcom_smd_channel_open() caps the buffer at
4 KiB:

	bb_size = min(channel->fifo_size, SZ_4K);

With a fifo larger than that, a wrapping packet of more than 4096 bytes would
pass every check and overrun the buffer.

Should the length be validated against both the fifo and bounce buffer sizes
when the header is parsed?
-- 
pw-bot: cr
