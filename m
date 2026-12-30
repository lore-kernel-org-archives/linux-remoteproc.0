Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644728;
	b=JeTOff4h8mWqsCMpuDHtJDUxaCQYDS9QEVea2fc9OMxqK8x/NvbP8Ia2GKPt5M/z1XUp
	 rKG1RjzczwIuhwNECFVmIxd2WKIIK8snmFwb835TGfX3w+t8cAL34Gcv2dWn5sGhLGddx
	 XeK58nckasai5mjQveJCqi/2srk1YLsxSo6m1GD5YkW6Id3Fxabeq/zcAsgcihYwrSOY5
	 OVi16o4//0bN+dZEFbEVv5ru54D19KgWYRHJnlIANX28xg/xBWccrzVWVuX0OLM3yhihN
	 LorNbycMGMep6+vpY0O+Dwzby6qUGsh07uN/ADh414rDTBBji+1uJ/STcZ8An7f0Wyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v4dqr9LougiO6CCr+qpsQz74x2ZOOFvRi85ZTH7DW5c=;
	b=V1QMlcp+MHJMKW7yaj+/V2cYH1OhJqqJdJEp9KKAUVHuod8zMuJW9LVOTlnquR8u3kwH
	 ZNvZx8ex0Qqn4eaTYujutLGQjF7AdY808wIu7GhuAbbivtPptn2lRijXGa8QIrjzcU7Su
	 a5AUbgTfoDcockr/glK8ELLcDHvez4jPfHU4ED9t5QKGc3vGi+g8WmNnFKW6hr8vZ85f8
	 7Y9XZhCbMHsqeC16F5rnWZ2eZm5nrU2p5PUAEzdqfj8GHEi8m3q2eMyOviioHqBw8W1ry
	 Hf4pHp9O7JOGbV4EP7I0DVbE5lUhxg3mR3X8S6BHvLzRJUX2Jm3dhTkqwclr6SBPEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUzvtXIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E55606A31F;
	Wed, 30 Dec 2026 15:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUzvtXIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EFB81F000D9;
	Wed, 30 Dec 2026 15:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644727;
	bh=v4dqr9LougiO6CCr+qpsQz74x2ZOOFvRi85ZTH7DW5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oUzvtXIuxiycnsDVwttsMcqIpt6iCGGoRal7gQF5uqdyFC4SM9IJVs916dRCfBgZh
	 fYetIc+ePYgxvOcJADw+Ney3HfvtEHkto9CtZFViPveGy0Obx/2r/tA4mBq7WXXBiw
	 fk4Dxq8V7Tt3ISl2XylrPIVQIrqAt0OfkTFJNBni1d9x3CcZY9kELALj5Bb0Sxi/Uf
	 1nuGrgEi542BYUb7C2SXbTnn7o/SR2jnRvtxzGTfawPysk39XQOo3NPSmwsuDDlapo
	 6fdXHcZf3ccjtvrgGqBnNroXcUJ+CBT5cOihjF0ZjcSpsRKKnG4LE95et1laL+9R45
	 y+dJwT9Sib4uA==
Message-ID: <sashiko-outbox-292988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] remoteproc: imx_rproc: always use non-blocking
 mailboxes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Valla" <francesco@valla.it>
Cc: imx@lists.linux.dev, linux-remoteproc@vger.kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-imx-mailbox-byvalue-v1-2-91fa9742d547@valla.it>
References: <20261230-imx-mailbox-byvalue-v1-0-91fa9742d547@valla.it>
 <20261230-imx-mailbox-byvalue-v1-2-91fa9742d547@valla.it>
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
Date: Wed, 30 Dec 2026 15:32:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] remoteproc: imx_rproc: non-blocking kicks can overflow mailbox
  TX queue
- [Medium] remoteproc: imx_rproc: dropping sys_off reset can stall
  i.MX7ULP reboot
- [Low] remoteproc: imx_rproc: unreachable error check in
  imx_rproc_kick_tx_done()
--

commit 6fb1c6f47002f871622e7343d3b86cc34990d038
Author: Francesco Valla <francesco@valla.it>

remoteproc: imx_rproc: always use non-blocking mailboxes

This patch switches the imx_rproc mailbox client to non-blocking mode
unconditionally, adds a tx_done callback to log kick failures, and
removes the i.MX7ULP sys-off prepare handler that previously reopened
the mailbox in non-blocking mode.

> diff --git a/drivers/remoteproc/imx_rproc.c b/drivers/remoteproc/imx_rpro=
c.c
> index 6668390826ee6..d00dcdc850d29 100644
> --- a/drivers/remoteproc/imx_rproc.c
> +++ b/drivers/remoteproc/imx_rproc.c

[ ... ]

> @@ -728,13 +727,21 @@ static void imx_rproc_kick(struct rproc *rproc, int=
 vqid)
>  	 */
>  	err =3D mbox_send_message(priv->tx_ch, imx_mu_to_message(vqid << 16));
>  	if (err < 0)
> -		dev_err(priv->dev, "%s: failed (%d, err:%d)\n",
> -			__func__, vqid, err);
> +		dev_err_ratelimited(priv->dev,
> +				    "failed to send kick for vqid %d: %d\n",
> +				    vqid, err);
> +}
> +
> +static void imx_rproc_kick_tx_done(struct mbox_client *cl, void *msg, in=
t ret)
> +{
> +	if (ret)
> +		dev_err_ratelimited(cl->dev, "failed to kick vqid %u: %d\n",
> +				    imx_mu_from_message(msg) >> 16, ret);
>  }

[Severity: Low]
Will imx_rproc_kick_tx_done() ever be called with a non-zero ret?

With cl->tx_block set to false, mbox_send_message() never hits the
-ETIME timeout path in tx_tick(), and imx-mailbox only ever calls
mbox_chan_txdone() with 0.  This makes the error check dead code while
dropping the 100 ms timeout reporting when the remote core stalls.

[ ... ]

> @@ -918,10 +925,10 @@ static int imx_rproc_xtr_mbox_init(struct rproc *rp=
roc, bool tx_block)
> =20
>  	cl =3D &priv->cl;
>  	cl->dev =3D dev;
> -	cl->tx_block =3D tx_block;
> -	cl->tx_tout =3D 100;
> +	cl->tx_block =3D false;
>  	cl->knows_txdone =3D false;
>  	cl->rx_callback =3D imx_rproc_rx_callback;
> +	cl->tx_done =3D imx_rproc_kick_tx_done;

[Severity: High]
Can non-blocking kicks overflow priv->tx_ch's 20-entry mailbox TX queue
and drop notifications for other virtqueues?

All virtqueues share a single depth-1 IMX_MU_TYPE_TX channel whose TX
completion runs in the threaded handler imx_mu_isr_th().  A burst of
more than MBOX_TX_QUEUE_LEN (20) kicks from virtio_rpmsg_bus or
virtio_can fills chan->msg_data[] before it drains.

Once full, add_to_rbuf() returns -ENOBUFS while rproc_virtio_notify()
still returns true, so a kick for another virtqueue (such as rvq buffer
replenishment) is silently lost and that virtqueue can stall.

Each overflow also triggers an un-ratelimited dev_err() in
mbox_send_message() ("Try increasing MBOX_TX_QUEUE_LEN"), bypassing the
dev_err_ratelimited() added in imx_rproc_kick().  Coalescing pending
kicks per vqid before submitting to priv->tx_ch would prevent this.

[ ... ]

> @@ -1247,22 +1254,6 @@ static int imx_rproc_detect_mode(struct imx_rproc =
*priv)
>  	return priv->ops->detect_mode(priv->rproc);
>  }
> =20
> -static int imx_rproc_sys_off_handler(struct sys_off_data *data)
> -{
> -	struct rproc *rproc =3D data->cb_data;
> -	int ret;
> -
> -	imx_rproc_free_mbox(rproc);
> -
> -	ret =3D imx_rproc_xtr_mbox_init(rproc, false);
> -	if (ret) {
> -		dev_err(&rproc->dev, "Failed to request non-blocking mbox\n");
> -		return NOTIFY_BAD;
> -	}
> -
> -	return NOTIFY_DONE;
> -}
> -

[Severity: Medium]
Does removing imx_rproc_sys_off_handler() risk stalling poweroff and
reboot on i.MX7ULP when a prior kick is still in flight?

Previously, imx_rproc_sys_off_handler() closed and reopened the mailbox
in the prepare phase, resetting chan->active_req to MBOX_NO_MSG.  Without
it, an earlier non-blocking kick can leave chan->active_req non-idle when
machine_power_off() or machine_restart() disables IRQs and stops CPUs.

Once IRQs are disabled and secondary CPUs are stopped, imx_mu_isr_th()
cannot run to clear chan->active_req.  When the atomic sys-off handler
calls imx_rproc_kick() -> mbox_send_message() -> msg_submit(), it skips
send_data(), so the kick never reaches the MU and the system hangs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-imx-mailbo=
x-byvalue-v1-0-91fa9742d547@valla.it?part=3D2
