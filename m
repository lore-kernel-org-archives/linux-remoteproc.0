Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652632;
	b=LsPzFTTIsBAMlczKUK5eQNS9IQ9ZHhmGbXEL6m3jzj6FvjAwH5pak5xz8I0Ra0Uv7c1r
	 8JAbA9ix+Jy+lmjCz/mIqKdrtMgkQSIptSJzYiVSZNqAIcIR4/EQaVJrRgUm3ZVoZxLG8
	 0alXChMP27dIT7T2CcFThK6VOt1n4fdT++pthZUOqp3YBZcGHPKsvPbL/Rxo/ry0lbeyS
	 hSFhDtRZxmCMyBbTU17OSG1TUv5p7ZpPxtmERBndHNU+kZ5qBhRcv17YEsWhX4SP46kRU
	 jIbQ+q2I7U5Ulc7C76qXwUpCVBfgXC0BWpTJW0UtEUQKFpntk0UkIu+XUiBoDR+7pkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hRKY7jqi5nzAILAyXCDiXwwhQvY3Kf1GIyYOhm2o8gs=;
	b=VnfzYEXRvAfpPodcRO3b/KIzIzszWS6GX9RkLxxz0MVx1ktdN/ItRkW3G6dyr46jRhfU
	 SLZHddvvDshL2AHDvqYCIap/KVhOa9z/EoejbSpYR/4QKFv7GyEUTWpuTg2hr/sAB21Hd
	 pINxOFUt6UNr0R9tM0C4LRnx+TtxAzxekqzVrYuMb52Oz2BXu9ogS/D8O320ehGtCU5Ic
	 p/Kpj/RwC0ZBhYNYrlCJsupMddBMC48nQl9aMZIfwiyX9+vpaYb69yqiRJJyjbrn7U28k
	 atzaPtXrMb5yLgVbV8xSjOv/hHQthscqediMKTP99ic+bJieAnwse8PqtC5IrFRT+GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5AEBdTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EDA606A683;
	Wed, 30 Dec 2026 17:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5AEBdTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473361F000C2;
	Wed, 30 Dec 2026 17:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652631;
	bh=hRKY7jqi5nzAILAyXCDiXwwhQvY3Kf1GIyYOhm2o8gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C5AEBdTltYLhysIBuV14nBlQQL0HuKc/jKtLC6HbJsW7fgLyNptA1AvVykMBYS3TB
	 okbCioaf28/7ZPI3TSMfsVrYtYfObVJBA2+1UkUqkVnP/dDxsJmeVGDqoMjUqmGWai
	 j1fsWHJHChQlmb7R6dPN/k/WldVWwNp4wxSqaPfl05HxYp2tVmx+bj87qDcZkPuiMQ
	 EXaBqVSg6ssxZDnebZlvs0ewMdN5go69nwWrqECbRhdN+UCTubjjlHZfQx1OVwYUO4
	 g2m9+XWP9lFnMbq5nr6xSmK77xtEep2iNbQVn6T1nHpQDQxaGv8BqInCyJzqZvAeAs
	 jwuouZtdAF5mg==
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
Subject: Re: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off
Date: Wed, 30 Dec 2026 09:43:50 -0800
Message-ID: <20261230174350.2788224-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com>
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
net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off

This commit adds an rx_lock and clears dmux->rx under it before terminating
the RX DMA channel in bam_dmux_power_off(). The RX callback now resubmits its
buffer under the same lock, and only if the channel is still set. The skb
allocation and DMA mapping are split out so that they stay outside the lock.

Link: https://sashiko.dev/#/bug/linux-bd9eaac2-26d2-48cd-b7ed-0c2144d48e33

> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
> index e1cc3038a724e..db42e2c826f14 100644
> --- a/drivers/net/wwan/qcom_bam_dmux.c
> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> @@ -78,6 +78,7 @@ struct bam_dmux {
>  	struct completion pc_ack_completion;
>  
>  	struct dma_chan *rx, *tx;
> +	spinlock_t rx_lock; /* Protect RX DMA channel */

[Severity: Low]
This isn't a runtime bug, but could the rx_lock comment in struct bam_dmux
(drivers/net/wwan/qcom_bam_dmux.c) be more precise about what is protected?

Only the resubmit block in bam_dmux_rx_callback() and the dmux->rx = NULL
store in bam_dmux_power_off() take the lock. These accesses to dmux->rx do
not:

    bam_dmux_power_on()        assigns, configures, submits and issues
    bam_dmux_power_off()       initial read into the local rx variable
    bam_dmux_runtime_resume()  if (!dmux->rx)
    bam_dmux_remove()          wait_event_timeout(..., !dmux->rx, ...)

bam_dmux_skb_dma_submit_rx() is also called both with and without the lock
held.

Would it be clearer to say that the lock serializes RX resubmission from the
DMA callback against the clearing of dmux->rx in power off?

>  	phys_addr_t dma_pool_base;
>  	size_t dma_pool_size;
>  	u64 dma_pool_perms;

[ ... ]

> -static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gfp)
> +static bool bam_dmux_skb_dma_prepare_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gfp)
>  {
>  	if (!skb_dma->skb) {
>  		skb_dma->skb = __netdev_alloc_skb(NULL, BAM_DMUX_BUFFER_SIZE, gfp);
> @@ -496,7 +497,12 @@ static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gf
>  		skb_put(skb_dma->skb, BAM_DMUX_BUFFER_SIZE);
>  	}

[Severity: High]
This isn't a bug introduced by this patch, but can stale kernel memory reach
the network stack through the buffers prepared here?

bam_dmux_skb_dma_prepare_rx() in drivers/net/wwan/qcom_bam_dmux.c allocates
the skb without __GFP_ZERO and marks all of BAM_DMUX_BUFFER_SIZE as valid.

bam_dmux_cmd_data() then takes the payload length only from the header
supplied by the modem:

	if (hdr->len > BAM_DMUX_MAX_DATA_SIZE) {
	...
	skb_pull(skb, sizeof(*hdr));
	skb_trim(skb, hdr->len);

hdr->len is bounded by the buffer size, but it is never compared with the
number of bytes actually transferred. The callback is registered with
dmaengine_desc_set_callback(), which carries no transfer result.

If the modem sends a short transfer with a large hdr->len, wouldn't the
unwritten tail be passed to netif_receive_skb()?

When a restricted DMA pool is used (qcom,vmid), swiotlb_tbl_map_single() also
copies the original buffer contents into the bounce pool at map time, even for
DMA_FROM_DEVICE:

	swiotlb_bounce(dev, tlb_addr, mapping_size, DMA_TO_DEVICE, pool);

Since bam_dmux_assign_dma_pool() gives the modem read/write access to that
pool, does this expose the uninitialized buffer contents to the modem each
time a buffer is mapped?

>  
> -	return bam_dmux_skb_dma_map(skb_dma, DMA_FROM_DEVICE) &&
> +	return bam_dmux_skb_dma_map(skb_dma, DMA_FROM_DEVICE);
> +}

[ ... ]

> @@ -610,8 +617,14 @@ static void bam_dmux_rx_callback(void *data)
>  	}
>  
>  out:
> -	if (bam_dmux_skb_dma_queue_rx(skb_dma, GFP_ATOMIC))
> +	if (!bam_dmux_skb_dma_prepare_rx(skb_dma, GFP_ATOMIC))
> +		return;
> +
> +	/* Do not resubmit the buffer if the RX channel is being torn down */
> +	spin_lock_irqsave(&dmux->rx_lock, flags);
> +	if (dmux->rx && bam_dmux_skb_dma_submit_rx(skb_dma))
>  		dma_async_issue_pending(dmux->rx);

[Severity: Medium]
This is a pre-existing issue, but is there anything that reposts an RX slot
when the refill in bam_dmux_rx_callback()
(drivers/net/wwan/qcom_bam_dmux.c) fails?

The refill can fail in any of these places:

    bam_dmux_skb_dma_prepare_rx()
      __netdev_alloc_skb(GFP_ATOMIC)
      dma_map_single()
    bam_dmux_skb_dma_submit_rx()
      bam_prep_slave_sg()
        kzalloc_flex(..., GFP_NOWAIT)

In each case the callback returns without posting a descriptor, and no retry
is scheduled. The only other place that posts RX buffers is
bam_dmux_power_on().

After BAM_DMUX_NUM_SKB such failures in one power session, the RX pipe would
have no descriptors left and no further RX completion could fire.

Would reception then stop until the remote side goes through a power-off and
power-on cycle?

> +	spin_unlock_irqrestore(&dmux->rx_lock, flags);
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can this callback requeue
register_netdev_work after bam_dmux_remove() has cancelled it, leading to a
use-after-free of struct bam_dmux?

In drivers/net/wwan/qcom_bam_dmux.c, bam_dmux_remove() cancels the work while
the RX channel is still active, and stops RX only later:

	cancel_work_sync(&dmux->register_netdev_work);
	...
	if (!wait_event_timeout(dmux->pc_wait, !dmux->rx, BAM_DMUX_REMOTE_TIMEOUT))
	...
	disable_irq(dmux->pc_irq);
	bam_dmux_power_off(dmux);

If a BAM_DMUX_CMD_OPEN message arrives in that window for a channel that has
no netdev:

    bam_dmux_rx_callback()
      bam_dmux_cmd_open()
        schedule_work(&dmux->register_netdev_work);

The work is not cancelled again after bam_dmux_power_off(), so it could run
after the devm-allocated struct bam_dmux is freed.

If it runs before the free, it can register a new netdev that nothing
unregisters, with bndev->dmux pointing at memory that is about to be freed. A
later ndo_open, ndo_stop or ndo_start_xmit call would then dereference it.

The new rx_lock covers only the buffer resubmission, and the command dispatch
happens before it is taken, so it does not close this window.

Should the work be cancelled, and any late netdev unregistered, once RX has
been stopped?

[ ... ]

>  static void bam_dmux_power_off(struct bam_dmux *dmux)
>  {
> +	struct dma_chan *rx = dmux->rx;
> +	unsigned long flags;
> +
>  	if (dmux->tx) {
>  		dmaengine_terminate_sync(dmux->tx);
>  		dma_release_channel(dmux->tx);
>  		dmux->tx = NULL;
>  	}

[Severity: High]
This is a pre-existing issue, but does the TX channel have the same race that
this patch closes for RX?

bam_dmux_power_off() in drivers/net/wwan/qcom_bam_dmux.c terminates, releases
and clears dmux->tx with no lock shared with the TX submitters. These
functions all read dmux->tx several times without a lock:

    bam_dmux_netdev_start_xmit()
    bam_dmux_send_cmd()
    bam_dmux_tx_wakeup_work()

If the remote side drops its power state while the local device is
runtime-active, for example on a modem crash or restart, bam_dmux_pc_irq()
can run bam_dmux_power_off() concurrently with them. The runtime PM reference
held by the TX paths does not exclude the IRQ thread.

For example, bam_dmux_tx_wakeup_work() ignores the submit result and always
issues:

	for_each_set_bit(i, &pending, BAM_DMUX_NUM_SKB) {
		bam_dmux_skb_dma_submit_tx(&dmux->tx_skbs[i]);
	}
	dma_async_issue_pending(dmux->tx);

dma_async_issue_pending() dereferences chan without a NULL check:

	chan->device->device_issue_pending(chan);

Can this dereference a NULL dmux->tx? In bam_dmux_netdev_start_xmit() and
bam_dmux_send_cmd(), dmux->tx is re-read after a successful submit, so could
it also be cleared in between there?

If the submitter still sees the old pointer, could it restart DMA on a channel
that is being released?

>  
> -	if (dmux->rx) {
> -		dmaengine_terminate_sync(dmux->rx);
> -		dma_release_channel(dmux->rx);
> +	if (rx) {
> +		spin_lock_irqsave(&dmux->rx_lock, flags);
>  		dmux->rx = NULL;
> +		spin_unlock_irqrestore(&dmux->rx_lock, flags);
> +
> +		dmaengine_terminate_sync(rx);
> +		dma_release_channel(rx);
>  	}
>  
>  	bam_dmux_free_skbs(dmux->rx_skbs, DMA_FROM_DEVICE);

[Severity: High]
This isn't a bug introduced by this patch, but what reclaims the in-flight
tx_skbs, and their runtime PM references, when bam_dmux_power_off()
(drivers/net/wwan/qcom_bam_dmux.c) terminates the TX channel?

bam_dma_terminate_all() frees outstanding descriptors without running their
callbacks, so bam_dmux_tx_done() is never called for them:

	pm_runtime_put_autosuspend(dmux->dev);

	if (skb_dma->addr)
		bam_dmux_skb_dma_unmap(skb_dma, DMA_TO_DEVICE);

Only rx_skbs are freed here. The tx_skbs are freed in bam_dmux_remove(), which
does not drop the PM references.

If the remote side drops its power state with TX in flight, for example on a
modem crash, the leaked references would keep the device runtime-active.
bam_dmux_runtime_resume() is the only place that requests a TX channel, and it
would not be called again.

Does dmux->tx then stay NULL after the modem returns, with all further TX
failing until the driver is rebound?

> @@ -890,6 +909,7 @@ static int bam_dmux_probe(struct platform_device *pdev)
>  	init_completion(&dmux->pc_ack_completion);
>  	complete_all(&dmux->pc_ack_completion);
>  
> +	spin_lock_init(&dmux->rx_lock);
>  	spin_lock_init(&dmux->tx_lock);
>  	INIT_WORK(&dmux->tx_wakeup_work, bam_dmux_tx_wakeup_work);
>  	INIT_WORK(&dmux->register_netdev_work, bam_dmux_register_netdev_work);

[Severity: Medium]
This is a pre-existing issue, but are the net devices allocated by
bam_dmux_register_netdev_work() (drivers/net/wwan/qcom_bam_dmux.c) leaked on
driver unbind?

bam_dmux_remove() unregisters them without a later free_netdev():

	unregister_netdevice_many(&list);
	rtnl_unlock();

netdev_run_todo() frees the device only when needs_free_netdev is set:

	if (dev->needs_free_netdev)
		free_netdev(dev);

bam_dmux_netdev_setup() does not set needs_free_netdev, and the only
free_netdev() call in the driver is on the register_netdev() failure path.

Would each unbind then leak one net_device per registered channel?
