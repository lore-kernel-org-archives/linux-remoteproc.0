Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018716;
	b=ZoK/hfEDzYhSYwz80C8KASyIitsIgUG0rGgBeJTte0iWGqOncI+xQZ3Yy6R482V1mdcu
	 GGnsIAZyr85vxVDqa4l1agz1Y0ctmLf+oDZPN4zE89L3d3XGLtPHre3fi5Y21uLzNDau9
	 BFPFaj9pIg7rwyoZXUE8Iqxo5eX+eUna6YN/gXwji143f7B0Q6em2yRbEBKllQRRZZXW4
	 P4gZOHbFETQRaMKrj+YUS2pc1LT46E53ekOdsTnyDkKp1fitcUlMYc+Jhf5dQMS59i0YI
	 gX3QuA3pkZsTnLAnexddhbxlIY/Q9Su5OPZqpPYerRX7MkB/rjnK49h+nNTtink03eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NOAanpRtKl9FW+qftKa4PRjke47mxB8UdbFUryMRYTc=;
	b=wJDKCqSypmzBx8xhXc/N1s9udJqnD3aErMtDpzGLFQ4JR5VfzqaIDe3Se+dDjOs8LUbW
	 ibYVDXrpWjk8dvGljqkKRcD7LAQe2uYbLInYl1ECH844Kw1HRO5BAncVF5KraY0MttT8J
	 Sk6CCHYFYXM7/4lvMAj6gLiatA/IBUc1ohArcAa9+MLgevkbfOU6MaD5DrfbBbgsGvgdH
	 +R0ncTH8KGXZwphhNtjSGkNMZ508TUtuANkyVse9BNNrJNFLJ8z4bCTU+QQkHUzf9Bxgu
	 xxhszRNb81M1edz3N8sNJp7WvfsNsDfGghGAI5U4QvHAhWWKchbMo6qGZGRKGW59Sog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KW5JHkan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8295606A68E;
	Wed, 23 Dec 2026 09:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KW5JHkan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4B21F000DA;
	Wed, 23 Dec 2026 09:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018716;
	bh=NOAanpRtKl9FW+qftKa4PRjke47mxB8UdbFUryMRYTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KW5JHkanHpI0hbQdY5xsbKpqN1xxGi/sOQHjHfvgK3HAgQfX0qDaSMAnnw+NHA2cV
	 WUfoiZNZEFwomq17OB0Am9TfSHFMt6TQfib6DioNKMIDa4qnUDq5zDJTKJxkCU02+v
	 Z3aCivd6y8Ep24XPQpJXJM6B3/HPXUyCoidk1XfKk2C3+cGjc6LNDTLVEA0wTH6Odg
	 d8Zfl3ZYMA8KnPOlmjXZU7qh9p/89vQx2lBaGhH/IMcY4mNyQgr0e+wcR6KFh0vTCZ
	 hoYi0W0MIkSRaAxuj6g4jga2xKb6plHaJUfq/VOb+AcK/u5jhAqtXOYZX7a3z59boo
	 DOjvvkBx1rSkw==
Message-ID: <sashiko-outbox-285871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
 <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:38:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rpmsg: qcom_smd: premature close lets concurrent opens corrupt
  active channels
- [Medium] rpmsg: qcom_smd: inconsistent tx_lock on channel state and
  SMEM updates
--

commit 1da6377d1de83b330fda09e26494e10906c137ce
Author: Loic Poulain <loic.poulain@oss.qualcomm.com>

rpmsg: qcom_smd: Abort blocked senders on edge removal

This commit closes all channels on an SMD edge and wakes up senders waiting
for tx space in qcom_smd_unregister_edge() before removing child rpmsg
devices.

Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7

> diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
> index 7dbe1c6efe41d..c6f104cf3f5f7 100644
> --- a/drivers/rpmsg/qcom_smd.c
> +++ b/drivers/rpmsg/qcom_smd.c
> @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device *=
dev, void *data)
>   */
>  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
>  {
> +	struct qcom_smd_channel *channel;
> +	unsigned long flags;
>  	int ret;
> =20
>  	disable_irq(edge->irq);
>  	cancel_work_sync(&edge->scan_work);
>  	cancel_work_sync(&edge->state_work);
> =20
> +	/*
> +	 * With the interrupt disabled, senders waiting for tx space will never
> +	 * be woken up. Close the channels and wake them up, so that they bail
> +	 * out instead of blocking the removal of their rpmsg device.
> +	 */
> +	list_for_each_entry(channel, &edge->channels, list) {
> +		spin_lock_irqsave(&channel->tx_lock, flags);
> +		qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> +		spin_unlock_irqrestore(&channel->tx_lock, flags);
> +		wake_up_interruptible_all(&channel->fblockread_event);
> +	}
> +
>  	ret =3D device_for_each_child(&edge->dev, NULL, qcom_smd_remove_device);

[Severity: High]
Can setting channel->state to SMD_CHANNEL_CLOSED here allow a concurrent
open to corrupt an active channel?

qcom_smd_create_ept() relies on channel->state !=3D SMD_CHANNEL_CLOSED as i=
ts
sole busy check.  Once qcom_smd_unregister_edge() sets SMD_CHANNEL_CLOSED
before device_for_each_child() removes child devices, an existing endpoint
(ept1) still owns channel->qsept and channel->bounce_buffer, while
channel->remote_state stays frozen at SMD_CHANNEL_OPENED because edge->irq
is disabled.

CPU0                                CPU1
qcom_smd_unregister_edge()
  disable_irq(edge->irq)
  qcom_smd_channel_set_state(ch,
      SMD_CHANNEL_CLOSED)
                                    rpmsg_eptdev_open()
                                      qcom_smd_create_ept()
                                        /* state =3D=3D CLOSED */
                                        ch->qsept =3D qsept2
                                        qcom_smd_channel_open()
                                          ch->bounce_buffer =3D kmalloc()
                                            <-- leaks ept1 buffer
                                          set_state(ch, OPENED)
  device_for_each_child()
    qcom_smd_destroy_ept(ept1)
      ch->qsept =3D NULL
                                    rpmsg_eptdev_release()
                                      qcom_smd_destroy_ept(ept2)
                                        qcom_smd_channel_close()
                                          qcom_smd_channel_set_callback()
                                            ch->qsept->ept.cb =3D NULL
                                              <-- NULL deref

If ept1 and ept2 are destroyed concurrently instead, qcom_smd_channel_close=
()
can also double free channel->bounce_buffer or hit a use-after-free on
channel->qsept->ept.  In addition, transitioning channel->state back to
SMD_CHANNEL_OPENED with edge->irq disabled allows senders to sleep forever
on fblockread_event again.

Setting a dedicated monotonic abort_tx flag under tx_lock before
device_for_each_child(), as qcom_glink_native_remove() does in
drivers/rpmsg/qcom_glink_native.c, would abort senders without making
active channels appear closed.

[Severity: Medium]
Is holding channel->tx_lock here sufficient to serialize channel state and
SMEM updates?

Other runtime state transitions, including qcom_smd_channel_open() and
qcom_smd_channel_close(), call qcom_smd_channel_set_state() and
qcom_smd_channel_reset() without holding channel->tx_lock.

CPU0                                CPU1
                                    qcom_smd_channel_open()
                                      qcom_smd_channel_set_state(ch,
                                          SMD_CHANNEL_OPENING)
qcom_smd_unregister_edge()
  spin_lock_irqsave(&ch->tx_lock)
  qcom_smd_channel_set_state(ch,
      SMD_CHANNEL_CLOSED)
  spin_unlock_irqrestore(...)
                                      qcom_smd_channel_set_state(ch,
                                          SMD_CHANNEL_OPENED)
                                        <-- unlocked, overwrites CLOSED

A concurrent qcom_smd_channel_open() or qcom_smd_channel_close() can tear
the tx SMEM state and flag updates, and an in-flight open can overwrite
SMD_CHANNEL_CLOSED back to SMD_CHANNEL_OPENED with edge->irq disabled.
Separately, __qcom_smd_send() reads channel->state locklessly without
READ_ONCE() inside wait_event_interruptible(), causing a data race with the
plain store in qcom_smd_channel_set_state().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wwan-fix-r=
emove-abba-v1-0-b46ee0968956@oss.qualcomm.com?part=3D1
