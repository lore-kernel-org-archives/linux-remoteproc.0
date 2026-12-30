Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652630;
	b=e5dc25bP1S05+susDjHdwzMugv4nimmitz519bQsVn4OyRANAH1npS04ezpN8PRV8RlD
	 tsbxvF9VyfP0Fkd3+yZtQofltNxQs7dKQGgLG2miwOhLqQ9rA293Vq5w0TlptDJHNdUOG
	 AVdj5BluCVxTmsCZcqWOLjk5K7aSV/UeHTeJD6EXdfUGqv5l9vaLHyq8e3XT7LEKhXOIn
	 SvaEYnHzMtTNXCImb6j7RtxidEb/0y6Ys4avRLr/8ZyfkNsG41YoNOZIZJQJMLDpusT6c
	 VyenvKJySljS5xVDCT3+DrPhXGhHltGWR/J4ahWvwogMB/fxAUhpMjeoP846hfro3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cT4+VjqhahRSVFRS1Z9+N6GI1ZdQ5glp0hCGQI0+gR8=;
	b=FoKS5J88X4e8GXv18bUOGGqzgCQGhXuXeNXrmIqaZRzbTYcG0qJ4AJ9l7m10FNhsLE0X
	 v7DOPoTTClXmzgfatDvmVOAEyfNndURcqeulMIw6JZT8o68mDEhmZhSJAYj9clngGZDw/
	 cLhQqb8K/E/uwxalDJAzIvoiVZF0a1UfUsgIazQ2UnOEsyW0aS2JuEQgdcADxC9fNrv8/
	 6FSqIewCTd2EoG64GEOz+3CcnAs6hXBOcgoeBEn1U6WIlsOK2lqHQf4KkkV4w8UFTtBj+
	 DRUsLPW4QqTMtqrkSE4hi6S91ZhSibsF0iGOy8gnMzKl5ZucFmU5QXD6zwMdMkwyRAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jRIM5H3/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1B1606A31F;
	Wed, 30 Dec 2026 17:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRIM5H3/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85ADB1F000C2;
	Wed, 30 Dec 2026 17:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652630;
	bh=cT4+VjqhahRSVFRS1Z9+N6GI1ZdQ5glp0hCGQI0+gR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jRIM5H3/rfByc/tyxpMM92WKDIBUbHAp3SLPwMH4FSBWTkaO/AN3WdNf1MzoXvZM+
	 F3z4HFqWy8Q6P3QfintuZxl/Ag30Xr8BoApED48TibOo3yBV/Co6F+Hm9XhowaThHw
	 mcrogts9QysZiPGaGBZijW8kfFuwvRjbLljpLwk6FXFe+U5G/XcTZUmodLEhy4nByA
	 WAf3SMQBnv9wvrTkAmDbj5Ff8T+gvCdpPjUCvEiNpuLC/TKky288ordIqdTM3n0GiH
	 pSUf4vvqzlTiSSxh1tKbXdXKcRpMvtuAbYNdoddmdDIzJwMyM6LhBe5/LJueJP89M1
	 jrr8fpvL4OH3Q==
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
Subject: Re: [PATCH 2/3] dmaengine: qcom: bam_dma: synchronize outstanding callbacks
Date: Wed, 30 Dec 2026 09:43:47 -0800
Message-ID: <20261230174348.2788175-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-2-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-2-b46ee0968956@oss.qualcomm.com>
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
dmaengine: qcom: bam_dma: synchronize outstanding callbacks

This commit adds a device_synchronize callback to the Qualcomm BAM DMA
driver, implemented with vchan_synchronize(). It lets
dmaengine_terminate_sync() wait for a client callback that the virt-dma
tasklet has already spliced to its local list. The changelog says clients
must stop publishing new descriptors before synchronous termination.

Link: https://patch.msgid.link/179474327837.103840.1575327107966587170@seu.edu.cn

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8b..8cee883c18229 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *chan)
>  	return 0;
>  }
>  

[Severity: Medium]
This is a pre-existing issue, but should bam_dma_terminate_all() hold a
runtime PM reference while it reprograms the pipe?

It calls bam_chan_init_hw() when desc_list is non-empty:

drivers/dma/qcom/bam_dma.c:bam_dma_terminate_all() {
    ...
		if (!list_empty(&bchan->desc_list)) {
			async_desc = list_first_entry(&bchan->desc_list,
						      struct bam_async_desc, desc_node);
			bam_chan_init_hw(bchan, async_desc->dir);
		}
    ...
}

bam_start_dma() calls pm_runtime_put_autosuspend() as soon as the
descriptors are kicked, so the controller can autosuspend after 100 ms with
descriptors still outstanding. bam_dma_runtime_suspend() then calls
clk_disable(bdev->bamclk).

If a client terminates after that, and no other consumer keeps the same
clock running, would these register accesses hit a gated block?

I did not find an in-tree case where the clock is really off at that point.
On msm8916 the blsp_dma clients list the same clock as their own iface
clock. bam_pause(), bam_resume(), bam_free_chan() and bam_start_dma() all
take the reference.

> +static void bam_dma_synchronize(struct dma_chan *chan)
> +{
> +	vchan_synchronize(&to_bam_chan(chan)->vc);
> +}

[Severity: High]
Can the awaited callback leave a new descriptor active after
bam_dma_synchronize() returns?

The changelog says:

    Clients must stop publishing new descriptors before calling synchronous
    termination, as the DMAEngine API requires. The BAM-DMUX client-side
    publication boundary is handled separately in this series.

The SLIMbus NGD driver is another in-tree BAM client, and it doesn't appear
to meet that requirement. Its RX callback always re-posts the buffer, with
no teardown check:

drivers/slimbus/qcom-ngd-ctrl.c:qcom_slim_ngd_rx_msgq_cb() {
    ...
	desc->desc->cookie = dmaengine_submit(desc->desc);
	dma_async_issue_pending(ctrl->dma_rx_channel);
}

while the teardown path frees the RX buffer right after the terminate:

drivers/slimbus/qcom-ngd-ctrl.c:qcom_slim_ngd_exit_dma() {
    ...
		dmaengine_terminate_sync(ctrl->dma_rx_channel);
		dma_free_coherent(ctrl->dev,
				  QCOM_SLIM_NGD_DESC_NUM * SLIM_MSGQ_BUF_LEN,
				  ctrl->rx_base, ctrl->rx_phys_base);
    ...
}

Could this sequence occur?

CPU A
vchan_complete()
   splices the completed descriptor to its local list
   qcom_slim_ngd_rx_msgq_cb() starts

CPU B
qcom_slim_ngd_exit_dma()
   dmaengine_terminate_sync()
      bam_dma_terminate_all() empties the lists

CPU A
qcom_slim_ngd_rx_msgq_cb()
   dma_async_issue_pending()
      bam_issue_pending()
         bam_start_dma() writes the FIFO and adds to desc_list

CPU B
      bam_dma_synchronize()
         tasklet_kill() waits for CPU A
         only desc_terminated is freed, which BAM never populates
   dma_free_coherent() frees ctrl->rx_base

The re-posted descriptor would still be on desc_list and in the hardware
FIFO. dma_release_channel()->bam_free_chan() would then find the list
non-empty, print "Cannot free busy channel" and skip bam_reset_channel(),
leaving the pipe armed.

Would a later DSP message then be written to the freed buffer, or fault if
the buffer is behind the SMMU, with the callback also reading the stale
desc->base?

qcom_slim_ngd_exit_dma() is reached from runtime suspend, from SSR/PDR down
events and from remove. qcom-ngd-ctrl.c is unchanged at the end of the
series.

Should that client also get a teardown flag, or a channel pointer cleared
under a lock that is held around resubmission, before it calls
dmaengine_terminate_sync()? The BAM-DMUX patch in this series uses that
approach.

[Severity: Low]
This is a pre-existing issue, but the kernel-doc for dma_tasklet() in
drivers/dma/qcom/bam_dma.c doesn't match what the function does:

 * Sets up next DMA operation and then processes all completed transactions

dma_tasklet() only walks the channels and calls bam_start_dma(). Completed
descriptors are handled by the per-channel virt-dma tasklet,
vchan_complete(), which is the one bam_dma_synchronize() waits for.

Could the comment be updated to say that?

> +
>  /**
>   * bam_pause - Pause DMA channel
>   * @chan: dma channel

[Severity: Medium]
This isn't a bug introduced by this patch, but is the runtime PM usage count
leaked when pm_runtime_get_sync() fails in bam_pause() and the other callers
in this file?

drivers/dma/qcom/bam_dma.c:bam_pause() {
    ...
	ret = pm_runtime_get_sync(bdev->dev);
	if (ret < 0)
		return ret;
    ...
}

pm_runtime_get_sync() leaves the usage counter incremented even when it
returns an error, for example when clk_enable() fails in
bam_dma_runtime_resume(). bam_resume(), bam_start_dma(), bam_dma_irq() and
bam_free_chan() have the same missing put.

In bam_free_chan() the early return also skips vchan_free_chan_resources(),
the pipe reset, the dma_free_wc() of the descriptor FIFO and the
active_channels decrement.

Are the descriptors and the FIFO memory leaked in that case as well?

> @@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pdev)
>  	bdev->common.device_pause = bam_pause;
>  	bdev->common.device_resume = bam_resume;
>  	bdev->common.device_terminate_all = bam_dma_terminate_all;
> +	bdev->common.device_synchronize = bam_dma_synchronize;

[Severity: High]
This is a pre-existing issue, but does bam_dma_remove() disable bamclk twice
and access BAM registers in between?

drivers/dma/qcom/bam_dma.c:bam_dma_remove() {
    ...
	pm_runtime_force_suspend(&pdev->dev);
    ...
	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
    ...
	clk_disable_unprepare(bdev->bamclk);
}

Probe takes a single enable with clk_prepare_enable(). With CONFIG_PM and a
non-NULL bamclk, the device is runtime suspended once
pm_runtime_force_suspend() returns, so bam_dma_runtime_suspend() has already
called clk_disable().

If nobody else holds the clock, does the BAM_IRQ_SRCS_MSK_EE write reach a
gated block?

If another device does hold it, does the final clk_disable_unprepare() drop
that device's enable reference? On msm8916, blsp_dma shares its clock with
the UART, I2C and SPI controllers.

There is also a related problem in the channel loop. If a channel still has
descriptors on desc_list, bam_dma_terminate_all()->bam_chan_init_hw()
unmasks the pipe interrupt again and sets P_EN after the global mask write.

The loop then calls dma_free_wc() on that pipe's descriptor FIFO. Should the
pipe be reset before its FIFO is freed?

[Severity: High]
This isn't a bug introduced by this patch, but can concurrent updates of
BAM_IRQ_SRCS_MSK_EE lose a channel's interrupt unmask bit?

This one register holds the mask bits for every channel.
bam_chan_init_hw() updates it under only the per-channel vc.lock:

	val = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
	val |= BIT(bchan->id);
	writel_relaxed(val, bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));

and bam_free_chan() does the same kind of update with no lock held:

	val = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
	val &= ~BIT(bchan->id);
	writel_relaxed(val, bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));

With two channels on the same controller:

CPU0, channel A                     CPU1, channel B
reads the mask register
                                    bam_chan_init_hw() sets BIT(B)
writes back its stale value,
clearing BIT(B)

Would channel B then stop raising completion interrupts?

bchan->initialized stays 1, so the bit is only set again by another
bam_chan_init_hw() on the same channel. The timeout path in
qup_i2c_bam_schedule_desc() doesn't terminate the channel, so later DMA
transfers on that I2C controller would keep timing out.

On msm8916 the UART, I2C and SPI controllers share blsp_dma. msm_serial
calls dmaengine_terminate_all() from its interrupt handler while RX DMA is
active, which can reach bam_chan_init_hw().

Does this register need a device-wide lock?

[Severity: Medium]
This is a pre-existing issue, but should bam_dma_irq() take its runtime PM
reference before calling process_channel_irqs()?

drivers/dma/qcom/bam_dma.c:bam_dma_irq() {
    ...
	srcs |= process_channel_irqs(bdev);

	/* kick off tasklet to start next dma transfer */
	if (srcs & P_IRQ)
		tasklet_schedule(&bdev->task);

	ret = pm_runtime_get_sync(bdev->dev);
	if (ret < 0)
		return IRQ_NONE;
    ...
}

process_channel_irqs() reads BAM_IRQ_SRCS_EE, BAM_P_IRQ_STTS and
BAM_P_SW_OFSTS and writes BAM_P_IRQ_CLR. No runtime PM reference is held
while a transfer is in flight, so a completion interrupt can be handled
while the controller is runtime suspended and its bamclk reference has been
dropped.

If the clock is really gated at that moment, could this cause a bus error in
hard interrupt context, or return invalid offsets that complete the wrong
descriptors?

In the device trees I checked (msm8916 blsp_dma and sdm845 cryptobam), the
DMA clients list the same clock and would normally keep it running during an
active transfer.

>  	bdev->common.device_issue_pending = bam_issue_pending;
>  	bdev->common.device_tx_status = bam_tx_status;
>  	bdev->common.dev = bdev->dev;
