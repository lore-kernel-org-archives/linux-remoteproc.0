Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468567;
	b=bgvoQwkNI/4q/F0ZnCInRVgewcA8U+yJr074tpOJyryyp6k1mVl2R2+mG0diSlC9PtVb
	 nJ6zDAEWeywrK2GnNBhAv1m+vWbnvLMJrcZsf2IPE4J1f2p76pJWeF3f4Pq9vZb7vjTjR
	 Dvg65xfbZ9xfi1hS+pBaLLkGpHjJH6ig3VGYePE7ry2Ilzl3CYIPMN4nGYaj6hxwpgBBV
	 Y+LQhsstCv6dFFtrpeoQG2QLYtI9mJ0tkt7zfIiQ/fkd+yhYugW3bkvCLC7Y2aWXRWNA8
	 n2r8ngeig8JJmbpUGwsFunssjzHIP/XGV7TeLeYSCGU93jQatsMKITXBHPUE4+n0dyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ce7iZCcW+EEqScvUqmvLmWiuc0kisDOipVfxy/eOQ+Q=;
	b=u1DSq6QiLVbAArD1ed/J7RxnP1bM7SVjkSXBbujc8OUY0BEmVCNRH68H0iqEVJSorpDk
	 H1ai/daqOhHbFQrMic9WS9DRNYDL3LR+HukHwuCORK4jNgrd0KGFGcvIXVXftPqt03jPR
	 h45vo6St7wQlOsP9Q8XYIi4wnYA7z6dg3ren1TB+B/r1esJvbAO6EokLz8xScuq9o1g2R
	 hNuKqbVmiidv5gOTf1Lx8i40jZCiUO2Gp6ZSltFf0ptuW8sNOfHVsiqdr6fNkiOwwyLCs
	 /PODrDwLoIt7i8l3CQTWyRgbH4gaFNxdjnlkDDcQ7/MkwxhZCroRqr2R1R+BD75uSRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPil75gw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF007606A31F;
	Mon, 28 Dec 2026 14:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPil75gw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B221F000D9;
	Mon, 28 Dec 2026 14:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468567;
	bh=ce7iZCcW+EEqScvUqmvLmWiuc0kisDOipVfxy/eOQ+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FPil75gwev6pNcUpgAKJZV5Gj24d9DywFxZ6Lb/J79b5VgrDEOpiDo4ul/P0pstDQ
	 u5JyefZcfNr5bZAZTufcuU3dxqZw9zQsJBoXCCtUkZhRSHv4Nnuix2rEBli/Q/2CfP
	 aPERt6GY0gfH2nbJ3GEjpsOkw5ble9scboTb+/zbx+e+UkevDBX0Aw0fwRvkVok9rM
	 9L0Bt4PEtqxoSFFsPomUDho2ZZOUis7UxUpo1OFohrs2vd9WEFi8pcQjAu7galAaa2
	 pCcElHze3FqNBK6DtR0P5bl0uyQViEtO+FTJI1p1o+Lj4818IWMna0PB2+oONSa/fb
	 6ZmbOKp4UZzhg==
Message-ID: <sashiko-outbox-290540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] rpmsg: qcom_smd: Receive packets larger than the
 fifo
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <arapaille@atlr-engineering.com>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228-smd-rx-fixes-send-v1-4-fe09cb9bc14d@atlr-engineering.com>
References: <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <20261228-smd-rx-fixes-send-v1-4-fe09cb9bc14d@atlr-engineering.com>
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
Date: Mon, 28 Dec 2026 14:36:06 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] rpmsg: qcom_smd: unaligned word-channel reads corrupt and
  leak pkt_buf
- [Medium] rpmsg: qcom_smd: callback error in
  qcom_smd_channel_recv_large() stalls channel
- [Medium] rpmsg: qcom_smd: unbounded GFP_ATOMIC kmalloc in hardirq
  under channels_lock
- [Low] rpmsg: qcom_smd: unsigned underflow in
  qcom_smd_channel_pkt_is_large()
- [Low] rpmsg: qcom_smd: near-FIFO packets demoted from recv_single() to
  recv_large()
--

commit e513fe6fa30d0abc894618ff964a6c7ff2eb9bc4
Author: Alexandre Rapaille <arapaille@atlr-engineering.com>

rpmsg: qcom_smd: Receive packets larger than the fifo

This commit adds multi-chunk reception for SMD packets larger than the
channel FIFO, reassembling them in a dynamically allocated buffer before
invoking the endpoint callback or draining and dropping them on allocation
failure.

> diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
> index 08c889321b232..7f4c0d547aa77 100644
> --- a/drivers/rpmsg/qcom_smd.c
> +++ b/drivers/rpmsg/qcom_smd.c

[ ... ]

> @@ -574,6 +579,55 @@ static int qcom_smd_channel_recv_single(struct qcom_=
smd_channel *channel)
>  	return 0;
>  }
> =20
> +/* The remote can keep the last word of the fifo free, so more never fit=
s */
> +static bool qcom_smd_channel_pkt_is_large(struct qcom_smd_channel *chann=
el)
> +{
> +	return channel->pkt_size > channel->fifo_size - sizeof(u32);
> +}

[Severity: Low]
Can channel->fifo_size - sizeof(u32) underflow here?

qcom_smem_get_private() enforces no minimum item size and
qcom_smd_create_channel() halves it without checking a lower bound, so a
malformed SMEM item can leave channel->fifo_size < 4 (including 0).
Since sizeof(u32) is size_t, the subtraction wraps and returns false.

> +
> +/*
> + * Collect the available part of a large packet, deliver it once complete
> + */
> +static int qcom_smd_channel_recv_large(struct qcom_smd_channel *channel,
> +				       unsigned int avail)
> +{
> +	struct rpmsg_endpoint *ept =3D &channel->qsept->ept;
> +	unsigned int len =3D min(avail, channel->pkt_size - channel->pkt_receiv=
ed);
> +	int ret;
> +
> +	if (len && !channel->pkt_received) {
> +		channel->pkt_buf =3D kmalloc(channel->pkt_size, GFP_ATOMIC | __GFP_NOW=
ARN);
> +		if (!channel->pkt_buf)
> +			dev_err_ratelimited(&channel->edge->dev,
> +					    "%s: dropping packet of %u bytes\n",
> +					    channel->name, channel->pkt_size);
> +	}

[Severity: Medium]
Should channel->pkt_size be bounded before passing it to kmalloc() here?

qcom_smd_channel_intr() reads pkt_size from the 32-bit remote header, and
qcom_smd_edge_intr() runs in hardirq context under edge->channels_lock and
channel->recv_lock.  A large pkt_size triggers high-order GFP_ATOMIC
allocations with IRQs disabled, draining reserves and stalling the edge.

Callbacks such as rpmsg_wwan_ctrl_callback() also call alloc_skb(len,
GFP_ATOMIC) while pkt_buf is still held, compounding allocation failures
under memory fragmentation.

> +
> +	/* Without a buffer still read the packet, or the channel stalls */
> +	if (channel->pkt_buf)
> +		qcom_smd_channel_peek(channel, channel->pkt_buf + channel->pkt_receive=
d, len);
> +	if (len)
> +		qcom_smd_channel_advance(channel, len);
> +	channel->pkt_received +=3D len;

[Severity: Medium]
Can an unaligned len corrupt the stream and leak uninitialized heap bytes
on word-aligned channels?

When channel->info_word is set, smd_copy_from_fifo() copies via
__ioread32_copy(dst, src, count / sizeof(u32)), dropping any trailing
len % 4 bytes and requiring 32-bit aligned addresses.

Advancing rx.tail and channel->pkt_received by the full unaligned len
misaligns subsequent 32-bit MMIO reads on that channel and leaves
unwritten kmalloc() bytes in pkt_buf that are passed to ept->cb() and
copied to userspace by rpmsg_ept_cb().

> +
> +	if (channel->pkt_received < channel->pkt_size)
> +		return -EAGAIN;
> +
> +	if (channel->pkt_buf) {
> +		ret =3D ept->cb(ept->rpdev, channel->pkt_buf, channel->pkt_size,
> +			      ept->priv, RPMSG_ADDR_ANY);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	kfree(channel->pkt_buf);
> +	channel->pkt_buf =3D NULL;
> +	channel->pkt_received =3D 0;
> +	channel->pkt_size =3D 0;
> +
> +	return 0;
> +}

[Severity: Medium]
Can a negative return from ept->cb() pin pkt_buf and stall the channel?

Unlike qcom_smd_channel_recv_single(), the packet has already been
drained from the FIFO before ept->cb() runs, and qcom_smd_channel_intr()
still signals the remote after breaking out of the loop.

When a callback such as rpmsg_wwan_ctrl_callback() returns -ENOMEM on
alloc_skb(len, GFP_ATOMIC), skipping cleanup pins pkt_buf until close if
the remote waits for a reply, and wedges the channel on persistent errors
as later interrupts re-enter with pkt_received =3D=3D pkt_size.

Only probe-window -EAGAIN from qcom_smd_qrtr_callback() is retried by
qcom_smd_announce_create(); other negative returns should probably free
pkt_buf and reset pkt_received and pkt_size.

[ ... ]

> @@ -618,6 +672,10 @@ static bool qcom_smd_channel_intr(struct qcom_smd_ch=
annel *channel)
>  			qcom_smd_channel_peek(channel, &pktlen, sizeof(pktlen));
>  			qcom_smd_channel_advance(channel, SMD_PACKET_HEADER_LEN);
>  			channel->pkt_size =3D le32_to_cpu(pktlen);
> +		} else if (qcom_smd_channel_pkt_is_large(channel)) {
> +			ret =3D qcom_smd_channel_recv_large(channel, avail);
> +			if (ret)
> +				break;
>  		} else if (channel->pkt_size && avail >=3D channel->pkt_size) {
>  			ret =3D qcom_smd_channel_recv_single(channel);
>  			if (ret)

[Severity: Low]
Does checking qcom_smd_channel_pkt_is_large() before avail >=3D
channel->pkt_size unnecessarily demote near-FIFO packets off the fast
path?

On byte-aligned channels, packets of size fifo_size - 3 to fifo_size - 1
can fit completely in the FIFO and in the pre-allocated
channel->bounce_buffer.  Routing them through
qcom_smd_channel_recv_large() forces per-packet GFP_ATOMIC allocation.

Checking channel->pkt_size && !channel->pkt_received && avail >=3D
channel->pkt_size first would preserve qcom_smd_channel_recv_single()
and avoid unnecessary copies and OOM drops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-smd-rx-fix=
es-send-v1-0-fe09cb9bc14d@atlr-engineering.com?part=3D4
