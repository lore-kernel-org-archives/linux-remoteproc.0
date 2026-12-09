Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834805;
	b=I+vkWs3GrNv0QTf4ZcmWOi2pIzjjIWWYhLdJaSmwhV0+97ERw07n+sJAhOo4Aw/noNOn
	 io7ZWaK7kTuCu/mC1I/ajLPOouNYapoFA1DaWtIxpf180SVOY8wkhqocbhabp2tzWMDy8
	 KJxx3r/aE1HqNdA2sE9ZNSrvDms96U5CbRzeiLYjsmbi0sx/tm5QDFDNauLMrwvuzahSG
	 kK2YAzyq66Bnm5ZFGO/Mo7fy8s+X9CmZTUnbKLT1vJJKydrvr/EJXg+MXupqvbj+LxWuJ
	 VXa8709S+f24B/GciQTTs9S7YCQGHGh/VqrxOO/G3i7Jal6BpcQH+b3x2Pp94VDySKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hRi/Lc8HU4Cl0DOBa2I22MMxyTLN14s8pJkwSdGj43w=;
	b=kYUMNr0JxWsLFas/0byrYgf1pHvzuj01E9UcW7MhKt2AjX9J4zvb8+BWih4ACM0Jg7rT
	 NGLclgKOXC6HdVAsvIweJEmx2F+oydQ4whSweZNX07PY4coPTXx3FyMOEEK60+J42Vj/H
	 VqtVOS+Zzi6HzWC4kx+NxqaIMIH3cufG7N/UB3R8DtqxXjj4ieqop5mkVMNzfINBMlLKs
	 EK5oRNNrce9YVPTT5miVoQDYnms7j1ZCAYKi9mq+3KGziu2suxUUxXm4wtWbVqKMKGOJF
	 ZXQeHREzsaWJwRAO13lRb6uLLuJn93PgQD2ldcefar/S4YBqOzmwT95/6frFvM2RhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MHQbao4l;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0944606A32D
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 16:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0944606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MHQbao4l
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b6b22be970so591510b3a.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 08:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796834804; x=1797439604; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hRi/Lc8HU4Cl0DOBa2I22MMxyTLN14s8pJkwSdGj43w=;
        b=MHQbao4lwXpXHBlq3OMal0OlouD0aPBPV/dBknALlQl1oFK6yiUnqO4eBE66ZYQEvb
         3Wtwi29J1l6bZFPrAz51amX4S0tMFLkG9ijXpkOR64hr9TdF5r/0ZpeNM82hk/pl4LtC
         eAoHMFr8JflHgG1yqUoexIz6U8nw/vzq7b5kIFM+xFAgTRZmojSEFvKLuQ76azzjzqPu
         kpHWe90BEx0RmzQGWC7it+bGbTH/wjaov8SL92q+tZNP1vlnpkINurNIljUrwAW3qozS
         MAuLJRdmopCAemGERoGINJELBstZRTwajhJtufmsqCczA8C9WJtoXnm8sQGgzLWtERRk
         DcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834804; x=1797439604;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRi/Lc8HU4Cl0DOBa2I22MMxyTLN14s8pJkwSdGj43w=;
        b=V6derKMyG2+G/ewrEI9sHdoOAMzaMS1Uj1gJQO21aggSldRJModdTsBlQOvW3Wa6N1
         6fBoXu5zJAuaKyA/GAYca3eapi38Y3uf1wjlkKzvQzgQBBwmwCivh09I7WZIiREoUXHk
         HXxIvxH59tMngmSwkLbQchdBooPYK53tQExFrMs66veyz4X0znjZAnYrJUSnTujD2fBR
         hCUWFgRCGY/LhqiNdFpSBzfJHHhY6xdXxmGVY1dgZcLBmxKaX5mJkFykVP5jkHQjCU9L
         hqRzWq8P2OtkOqgnOOJLQjH6tl4Wp5s4AFHdQKv8RH9uNek6zasF14/AE2sbJv7vswW+
         5oRA==
X-Forwarded-Encrypted: i=1; AL+hErE6YPikumGgSIWg096yk8Ol4KkkctE1GGsMPZna/XLuJD0vnNC7xbxVd9Krm5bit2LWG0L3wNXFtIiQTKlDARcn@vger.kernel.org
X-Gm-Message-State: APuU4Z9z7inczoBIhk57I1/GFOq7CiMgjkr5kw5xQOFnLr5XYFqflflS
	u7GU/JRnBF3t1y6PZlb/KWyw552LZ0Wj+u5VsLb08SgSIvLLDowN1iR5JwyzDiWvN2M=
X-Gm-Gg: AZFdTZcoQXTF9fmqeRYLYORsSRvwh9ahJIvVGGQLImvD/fdh0qoHPDahpXUb7bxOmba
	aztLrgDXbwhqfL8kepbxMyhHIGHvx5OHPH5Qskk28GAyuU1aGbA1DqQNjjLjsynqSzJahiCogMT
	XcGAI61aWyydff0aVv/digkjPK5PSuRUNTukltPH2p6XZZy/tUouC36RHRKG46/HlEYDyS6yEN4
	mB4BkqkZPAPJPM6Wwvr4i7/XMGvGMr7MMno7euuWQIcgrUfka8lCreryIOOeXAH9RFzJXsoFaVD
	zl6Wm/lQDyukapIjdl55sA6OMOOELeb1Um7Bk/bFTGvDYbsjBDdYZCDcGpK2FkSQslF3gHtyLcT
	tot8s4y0hd9UCoXSlkY+RJuh/fENnIYRZxpFQP67ywdtmeXZ3I2YT11I4osxQGJDBu/pIzNAkdc
	QsgCXH6BDaJgsVH16NzbzpKBhwnHWdg0schKM7e+KZ51Adx3/AWX+PCuHMShMV/KEZdCW4HBrnu
	obUS6PDMxm+5HDzC6kFqIBC59bEmxQQTgx8fxM0PqzKAR5cjKOHH9p7hWLxB4y3pmxJoZI9XwjM
	LVGAOnifUojPobOILAlZ8utfVsATUGY=
X-Received: by 2002:a05:6a00:2387:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8e4fef06cd8mr3812605b3a.10.1796834803973;
        Wed, 09 Dec 2026 08:46:43 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d03c0sm2048279b3a.20.2026.12.09.08.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:46:43 -0800 (PST)
Date: Wed, 9 Dec 2026 10:46:41 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Chrispine Tinega <dev@chrispinetinega.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] rpmsg: char: Drop messages that arrive while the
 device is closed
Message-ID: <axmF8ZenKkS8JqyO@p14s>
References: <20261209065551.1292545-1-dev@chrispinetinega.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209065551.1292545-1-dev@chrispinetinega.com>

On Wed, Dec 09, 2026 at 09:55:51AM +0300, Chrispine Tinega wrote:
> A char device bound to an rpmsg channel reuses the channel's default
> endpoint, and that endpoint stays bound when the last file is closed.
> rpmsg_ept_cb() keeps running and appends an skb to eptdev->queue for
> every message, with no limit. The queue is purged only on release, so
> nothing frees it while the device stays closed.
> 
> An endpoint created through RPMSG_CREATE_EPT_IOCTL does not have this
> problem: it is destroyed on release, and messages sent to it while the
> device is closed are dropped by the bus.
> 
> On a TI AM62x whose M4F core sends about four 64-byte messages a
> second, kernel memory that cannot be reclaimed grew by 2.2 MB in the
> 10 minutes the reading process was stopped, about 850 bytes a message.
> At that rate a reader that is down for a day holds about 320 MB.
> 
> Drop messages while eptdev->ept is NULL, as the bus already does for an
> endpoint that does not exist. This also drops a message that a
> transport delivers from inside rpmsg_create_ept(), before
> rpmsg_eptdev_open() sets eptdev->ept, which was queued until now. The
> device is not open yet at that point.
> 
> Hold eptdev->queue_lock (irqsave) around the check and enqueue in
> rpmsg_ept_cb() and around updates to eptdev->ept, and purge the queue
> in rpmsg_eptdev_release() before releasing eptdev->ept_lock. This
> prevents an in-flight callback from enqueuing an skb after release has
> purged the queue, and prevents a concurrent open from racing with the
> purge. Release already discards whatever the last reader left unread,
> so delivery across a close is not something a reader can depend on
> today.
> 
> Fixes: bc69d1066569 ("rpmsg: char: Introduce the "rpmsg-raw" channel")
> Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
> ---
> Changes in v3:
> - Drop the eptdev->default_ept condition, as Mathieu asked: check
>   eptdev->ept alone. A message that a transport delivers from inside
>   rpmsg_create_ept(), before rpmsg_eptdev_open() sets eptdev->ept, is
>   now dropped on a non-default endpoint too, where v2 still queued it.
> - Reword the comment in rpmsg_ept_cb() and the commit message to match.
> 
> v2: https://lore.kernel.org/all/20261123191453.1172967-1-dev@chrispinetinega.com/
> v1: https://lore.kernel.org/all/20261115110040.363306-1-dev@chrispinetinega.com/
> 
>  drivers/rpmsg/rpmsg_char.c | 32 +++++++++++++++++++++++++++-----
>  1 file changed, 27 insertions(+), 5 deletions(-)
>

Applied.

Thanks,
Mathieu
 
> diff --git a/drivers/rpmsg/rpmsg_char.c b/drivers/rpmsg/rpmsg_char.c
> index d8868faacdc3..fb03adac5fd8 100644
> --- a/drivers/rpmsg/rpmsg_char.c
> +++ b/drivers/rpmsg/rpmsg_char.c
> @@ -77,6 +77,7 @@ struct rpmsg_eptdev {
>  int rpmsg_chrdev_eptdev_destroy(struct device *dev, void *data)
>  {
>  	struct rpmsg_eptdev *eptdev = dev_to_eptdev(dev);
> +	unsigned long flags;
>  
>  	mutex_lock(&eptdev->ept_lock);
>  	if (!eptdev->rpdev) {
> @@ -89,7 +90,9 @@ int rpmsg_chrdev_eptdev_destroy(struct device *dev, void *data)
>  		/* The default endpoint is released by the rpmsg core */
>  		if (!eptdev->default_ept)
>  			rpmsg_destroy_ept(eptdev->ept);
> +		spin_lock_irqsave(&eptdev->queue_lock, flags);
>  		eptdev->ept = NULL;
> +		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
>  	}
>  	mutex_unlock(&eptdev->ept_lock);
>  
> @@ -108,19 +111,32 @@ static int rpmsg_ept_cb(struct rpmsg_device *rpdev, void *buf, int len,
>  {
>  	struct rpmsg_eptdev *eptdev = priv;
>  	struct sk_buff *skb;
> +	unsigned long flags;
>  
>  	if (!eptdev)
>  		return 0;
>  
> +	spin_lock_irqsave(&eptdev->queue_lock, flags);
> +	/*
> +	 * No file has the endpoint open. A channel's default endpoint stays
> +	 * bound while the device is closed, so this callback keeps running,
> +	 * and queuing now would grow the queue without limit until the device
> +	 * is opened again. Drop the message.
> +	 */
> +	if (!eptdev->ept) {
> +		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
> +		return 0;
> +	}
> +
>  	skb = alloc_skb(len, GFP_ATOMIC);
> -	if (!skb)
> +	if (!skb) {
> +		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
>  		return -ENOMEM;
> +	}
>  
>  	skb_put_data(skb, buf, len);
> -
> -	spin_lock(&eptdev->queue_lock);
>  	skb_queue_tail(&eptdev->queue, skb);
> -	spin_unlock(&eptdev->queue_lock);
> +	spin_unlock_irqrestore(&eptdev->queue_lock, flags);
>  
>  	/* wake up any blocking processes, waiting for new data */
>  	wake_up_interruptible(&eptdev->readq);
> @@ -149,6 +165,7 @@ static int rpmsg_eptdev_open(struct inode *inode, struct file *filp)
>  	struct rpmsg_endpoint *ept;
>  	struct rpmsg_device *rpdev = eptdev->rpdev;
>  	struct device *dev = &eptdev->dev;
> +	unsigned long flags;
>  
>  	mutex_lock(&eptdev->ept_lock);
>  	if (eptdev->ept) {
> @@ -180,7 +197,9 @@ static int rpmsg_eptdev_open(struct inode *inode, struct file *filp)
>  	}
>  
>  	ept->flow_cb = rpmsg_ept_flow_cb;
> +	spin_lock_irqsave(&eptdev->queue_lock, flags);
>  	eptdev->ept = ept;
> +	spin_unlock_irqrestore(&eptdev->queue_lock, flags);
>  	filp->private_data = eptdev;
>  	mutex_unlock(&eptdev->ept_lock);
>  
> @@ -191,19 +210,22 @@ static int rpmsg_eptdev_release(struct inode *inode, struct file *filp)
>  {
>  	struct rpmsg_eptdev *eptdev = cdev_to_eptdev(inode->i_cdev);
>  	struct device *dev = &eptdev->dev;
> +	unsigned long flags;
>  
>  	/* Close the endpoint, if it's not already destroyed by the parent */
>  	mutex_lock(&eptdev->ept_lock);
>  	if (eptdev->ept) {
>  		if (!eptdev->default_ept)
>  			rpmsg_destroy_ept(eptdev->ept);
> +		spin_lock_irqsave(&eptdev->queue_lock, flags);
>  		eptdev->ept = NULL;
> +		spin_unlock_irqrestore(&eptdev->queue_lock, flags);
>  	}
> -	mutex_unlock(&eptdev->ept_lock);
>  	eptdev->remote_flow_updated = false;
>  
>  	/* Discard all SKBs */
>  	skb_queue_purge(&eptdev->queue);
> +	mutex_unlock(&eptdev->ept_lock);
>  
>  	put_device(dev);
>  
> 
> base-commit: 965089d20d55154ccb9949dc6a8dc0e40ced067e
> -- 
> 2.53.0
> 
