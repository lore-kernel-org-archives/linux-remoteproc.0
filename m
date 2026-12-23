Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018717;
	b=f4oRnXgTQEvxwHeKFbacV66ED+eZgNM3reYlLCZgVi5FJZqNr+nonbrPWKHtPwa4XhwW
	 xsCrXsoSoqiM3gZ6yf0guwZ11k/X3L+XRHdOf4aJ5Qyk2K2IqMaSpVVHficOI82quW1NG
	 2AV4Egnkt9rD8/B/YTeNwFsGiDIj+h17O85dkMvrlsvipJIj6T6flQR2eJ/7DI/9p4QkB
	 7OW5iIoxOObxxhpsUG+VXx6wRJw/kSR4UsWCcW8Za7kakobchis75MUn93T2gpS3h8+Qr
	 PRMP85KvfxKxqjqdVPRvtguhnM9Z6jSKSxEf0xSSVvPZkuZ6vu6RBTlNvf+fqY9ezwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MDLlZmN7/yeRfST+S01TMYy3YltmQnPTKjXdOyn9yfk=;
	b=cZu9HxU1yq5Nqf1hTjoonRm2Xpfuf9Odkfjbb+HH3Cv9DTyIkU+VGmInxVymZvFpuq07
	 sGKvPL8PBP5GuVft81oEDDKm8JIZ0kx5d1SHB6u839jxC7xu4HtvzVyl1K/xlDod6Q08x
	 Kw5h0T+ypQmrQ7YgHLAPqKIhofTnhvOIC5iEBbVagCN6wj8mk31SclirIYAxHzdNOTDK3
	 gUjgWZl29wg/1kuuIgJ26lJWjS6uBBfLyeyG2ZOaNkGhzcYhvXCzK3ls5qkjmMVNibfzh
	 PHN7kPDNVVY3c42Qj7M98AjplzOiMxm73sCdlzEH9P7gfhjaAPYq7mKP6B8wk8ekYVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8r0NOcl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69B6606A338;
	Wed, 23 Dec 2026 09:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8r0NOcl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FEB1F000DA;
	Wed, 23 Dec 2026 09:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018717;
	bh=MDLlZmN7/yeRfST+S01TMYy3YltmQnPTKjXdOyn9yfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M8r0NOcl5L1KiYVhjfVs4JvzsLKBYID7Fq//Lfd/E/+LO89BZ/8pIUiMUw9uXOtmC
	 BlCFTiKEzd7g4BbMnkWAbwdWlOig24kLDss2m7T64zreFLD5l1VDcIAhguKAbXQ6ib
	 hlSNjmaba2ccnoCOs59gxIY2QxGO569tJZqy2al5TxFaBKAFFC+jm3zmFNfqfx9PGg
	 R/SBI3VxYhb3SFQvv1wspuRhepfHr5pMNTptSyLfl4E9lU+DvZETv9Mhtz1KCQh/+V
	 rFMecWrB2L/qfrJQS+VrtqPLGC20+gXmv73GJzvCTU84+aogYIH3SZRHdLdKQP+Cdy
	 YtqeoiCGkJAiw==
Message-ID: <sashiko-outbox-285873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers
 during power off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
 <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:38:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: wwan: qcom_bam_dmux: per-packet rx_lock disables IRQs
  over DMA prep
- [Low] net: wwan: qcom_bam_dmux: false sharing between rx_lock and tx
  pointer
--

commit 00389ca2a901d6c5dc57193e4965b40b0afee637
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off

This commit adds an rx_lock spinlock to serialize clearing dmux->rx during
power off against RX buffer resubmission in bam_dmux_rx_callback(), keeping
SKB allocation and DMA mapping outside the lock.

Link: https://sashiko.dev/#/bug/linux-bd9eaac2-26d2-48cd-b7ed-0c2144d48e33

> diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam=
_dmux.c
> index e1cc3038a724e..db42e2c826f14 100644
> --- a/drivers/net/wwan/qcom_bam_dmux.c
> +++ b/drivers/net/wwan/qcom_bam_dmux.c
> @@ -78,6 +78,7 @@ struct bam_dmux {
>  	struct completion pc_ack_completion;
> =20
>  	struct dma_chan *rx, *tx;
> +	spinlock_t rx_lock; /* Protect RX DMA channel */
>  	phys_addr_t dma_pool_base;
>  	size_t dma_pool_size;
>  	u64 dma_pool_perms;

[Severity: Low]
Does placing rx_lock right after struct dma_chan *rx, *tx introduce false
sharing on full-duplex traffic?

bam_dmux_rx_callback() dirties rx_lock on every received packet, while
bam_dmux_skb_dma_submit_tx() and bam_dmux_netdev_start_xmit() read
dmux->tx on every transmitted packet.  With rx_lock and tx on the same
cacheline, concurrent RX and TX on different CPUs will bounce it.

Separating rx_lock from tx, or avoiding a per-packet lock, would prevent
this.

[ ... ]

> @@ -610,8 +617,14 @@ static void bam_dmux_rx_callback(void *data)
>  	}
> =20
>  out:
> -	if (bam_dmux_skb_dma_queue_rx(skb_dma, GFP_ATOMIC))
> +	if (!bam_dmux_skb_dma_prepare_rx(skb_dma, GFP_ATOMIC))
> +		return;
> +
> +	/* Do not resubmit the buffer if the RX channel is being torn down */
> +	spin_lock_irqsave(&dmux->rx_lock, flags);
> +	if (dmux->rx && bam_dmux_skb_dma_submit_rx(skb_dma))
>  		dma_async_issue_pending(dmux->rx);
> +	spin_unlock_irqrestore(&dmux->rx_lock, flags);
>  }

[Severity: Medium]
Can rx_lock avoid disabling hard IRQs across DMA descriptor allocation and
submission on every received packet?

Inside spin_lock_irqsave(&dmux->rx_lock, flags),
bam_dmux_skb_dma_submit_rx() calls bam_prep_slave_sg(), which allocates
descriptors via kzalloc_flex(..., GFP_NOWAIT) and then issues MMIO writes
in dma_async_issue_pending(), increasing per-packet hard-IRQ latency.

Because bam_dmux_rx_callback() runs in tasklet context and
bam_dmux_power_off() already sleeps in dmaengine_terminate_sync(),
protecting dmux->rx with RCU (rcu_read_lock() here and synchronize_rcu()
on power off) would avoid per-packet locking and disabling hard IRQs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wwan-fix-r=
emove-abba-v1-0-b46ee0968956@oss.qualcomm.com?part=3D3
