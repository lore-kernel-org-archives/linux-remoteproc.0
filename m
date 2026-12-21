Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845597;
	b=Bds+9pg4+IYsXsvtuzaaBet+RYFuvb5Ao9h22sPUk1oNp81p76tps5ec2vHS9c9cLXcX
	 TuWiVaDiiHMwjlRG9NqdYKClh+QEbVDWtsK2SFZYyDaWWaKqCFi0+mOdQt0e3mr0YRtKJ
	 Qinrz0lXa4WINLh2JxljraNc5xWGV1oetLt3+fp4uNwN05A8+S58zksC7lGz4fjcoCByC
	 4b/Kyj3Oy7QDwm4oMx9BX3BjNYqDbhr4mzDgY7w/RUBrjzWFol7u+jVUky4rz/w2mAuJF
	 EbqOIX34Vi2NGzKj2yWmnWbKg41G4p+d4CIQcSNtzMltkV5Aqh11l4cHC9ty8p8tL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XWks1SmYbkcF2OGNi2kO+C9j6MW9R3iCkXB/B6LX20U=;
	b=gVMJmJL3xfPppGm5lrjiMASiZtFJJ1TNbN73hi9+4tUXjOwkDqM1DU7FdkhGduM6dc/F
	 +VHpAkt/4o/6/Rzz9ENsEVlcXqCWFYiN7u/9UrFqFAcEq4aVn11rGeVtPsNoJ/dPm9iXB
	 m4t2RieY4q/bBwni2Nm3N7DroWTFxEUJ4TfgUefUC17upcg4JQWw+PgTGlf5venXu9uFn
	 7ykXsXqfF6stp93VE0HhbDtQ74503azrDvxTNGau99XvFWcgaTv7rPqZvTmHg5CPZox/y
	 qjxrjGl3tsbtJhX8HNpObXSoFGNWIMeT88wjT/qlRr2xvVgN8/8s1Tq3IUfoiaw96tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FM7pWFSb;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C17606A332;
	Mon, 21 Dec 2026 09:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C17606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FM7pWFSb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797845597; x=1829381597;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XWks1SmYbkcF2OGNi2kO+C9j6MW9R3iCkXB/B6LX20U=;
  b=FM7pWFSbtYxTPLiM3NhEq/O2vHe4/fwgUv0kX4d9uR0VS/KbKOJXigkl
   K7O6w8RymWZD8YBXyW2PUmNqXbJRniCW+e0rVJf3vSogKcjmJ6wbIIp9I
   NKtXOX/a9CoPUtVRmJuD4032SyGUPvkuGgjC7suyndc/2h0IimK6HU5SD
   8kuakPLFQb8+XJpJgwieejd5E8arGfVGSzIZIl0H3uletSbYAikPDEPd4
   zcCQaqLa3/04e3zpZmNnyuguECh8/74II2YMCeTtd/yoK5844EjFbKk5X
   hBmz8Kbb2LYHjMiaswpyAmoyMfG/2c+IsYa6H5soIpRQBiMPD9Ro29bfn
   g==;
X-CSE-ConnectionGUID: ifgXt3F5SiCvPEX5RHMBpg==
X-CSE-MsgGUID: Yq3bHdM6SseMnAf2J26cyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6788351"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6788351"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:33:16 -0800
X-CSE-ConnectionGUID: IZcK0qauTdSkTUphcFaS8w==
X-CSE-MsgGUID: zncLMDGFSYajoPBBCdBSow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18936429"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.123])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:33:09 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id E0EDF1205E3;
	Mon, 21 Dec 2026 11:33:10 +0200 (EET)
Date: Mon, 21 Dec 2026 11:33:10 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sebastian Fricke <sebastian.fricke@collabora.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Haoxiang Li <lihaoxiang@isrc.iscas.ac.cn>,
	Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Alexandre Courbot <acourbot@chromium.org>,
	Xiaoyong Lu <xiaoyong.lu@mediatek.com>,
	George Sun <george.sun@mediatek.com>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, llvm@lists.linux.dev,
	Mehdi Djait <mehdi.djait@linux.intel.com>
Subject: Re: [PATCH 30/34] media: mc: pin the request callback owner until
 release returns
Message-ID: <ayjyVov7NffAv6wG@kekkonen.localdomain>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
 <20261220100028.2627682-31-kyrie.wu@mediatek.com>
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
In-Reply-To: <20261220100028.2627682-31-kyrie.wu@mediatek.com>

Hi Kyrie,

Thanks for the patch.

On Sun, Dec 20, 2026 at 06:00:24PM +0800, Kyrie Wu wrote:
> Media requests can outlive their media file and devnode registration. Pin
> the module owning the media devnode before entering a custom request
> allocator and retain that reference until the final request free callback
> returns.
> 
> Snapshot the owner under graph_mutex, reject an unregistered device or
> unloading module, and balance the reference on allocation and file
> descriptor failures. Save the owner locally before req_free can release the
> request memory.
> 
> Detach the media devnode under graph_mutex before unregistering it.
> Request allocation snapshots and pins the callback owner under the same
> lock, so it cannot look up the node while teardown releases it.

Pinning the driver module isn't enough here: you also need to make sure the
device's context struct stays around. Instead, I'd do this change as part
of the media device refcounting patches (or after them). Mehdi has been
working on this most recently (cc'd but don't expect a quick reply).

> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> ---
>  drivers/media/mc/mc-device.c  |  9 ++++++---
>  drivers/media/mc/mc-request.c | 20 +++++++++++++++++++-
>  include/media/media-request.h |  2 ++
>  3 files changed, 27 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/mc/mc-device.c b/drivers/media/mc/mc-device.c
> index f8ea7cfe10b2..b3234e4226d3 100644
> --- a/drivers/media/mc/mc-device.c
> +++ b/drivers/media/mc/mc-device.c
> @@ -810,6 +810,7 @@ EXPORT_SYMBOL_GPL(media_device_unregister_entity_notify);
>  
>  void media_device_unregister(struct media_device *mdev)
>  {
> +	struct media_devnode *devnode;
>  	struct media_entity *entity;
>  	struct media_entity *next;
>  	struct media_interface *intf, *tmp_intf;
> @@ -849,15 +850,17 @@ void media_device_unregister(struct media_device *mdev)
>  		media_gobj_destroy(&intf->graph_obj);
>  	}
>  
> +	/* Stop request allocators from finding the node before releasing it. */
> +	devnode = mdev->devnode;
> +	mdev->devnode = NULL;
>  	mutex_unlock(&mdev->graph_mutex);
>  
>  	dev_dbg(mdev->dev, "Media device unregistered\n");
>  
>  	debugfs_remove_recursive(mdev->media_dir);
> -	device_remove_file(&mdev->devnode->dev, &dev_attr_model);
> -	media_devnode_unregister(mdev->devnode);
> +	device_remove_file(&devnode->dev, &dev_attr_model);
> +	media_devnode_unregister(devnode);
>  	/* devnode free is handled in media_devnode_*() */
> -	mdev->devnode = NULL;
>  }
>  EXPORT_SYMBOL_GPL(media_device_unregister);
>  
> diff --git a/drivers/media/mc/mc-request.c b/drivers/media/mc/mc-request.c
> index e1387f039780..6de613b8cfdd 100644
> --- a/drivers/media/mc/mc-request.c
> +++ b/drivers/media/mc/mc-request.c
> @@ -13,8 +13,10 @@
>  #include <linux/anon_inodes.h>
>  #include <linux/file.h>
>  #include <linux/refcount.h>
> +#include <linux/module.h>
>  
>  #include <media/media-device.h>
> +#include <media/media-devnode.h>
>  #include <media/media-request.h>
>  
>  static const char * const request_state[] = {
> @@ -63,6 +65,7 @@ static void media_request_release(struct kref *kref)
>  	struct media_request *req =
>  		container_of(kref, struct media_request, kref);
>  	struct media_device *mdev = req->mdev;
> +	struct module *owner = req->owner;
>  
>  	dev_dbg(mdev->dev, "request: release %s\n", req->debug_str);
>  
> @@ -76,6 +79,7 @@ static void media_request_release(struct kref *kref)
>  	else
>  		kfree(req);
>  	atomic_dec(&mdev->num_requests);
> +	module_put(owner);
>  }
>  
>  void media_request_put(struct media_request *req)
> @@ -289,19 +293,32 @@ EXPORT_SYMBOL_GPL(media_request_get_by_fd);
>  int media_request_alloc(struct media_device *mdev, int *alloc_fd)
>  {
>  	struct media_request *req;
> +	struct module *owner;
>  	int ret;
>  
>  	/* Either both are NULL or both are non-NULL */
>  	if (WARN_ON(!mdev->ops->req_alloc ^ !mdev->ops->req_free))
>  		return -ENOMEM;
>  
> +	/* Snapshot the callback owner before unregister clears the devnode. */
> +	mutex_lock(&mdev->graph_mutex);
> +	owner = mdev->devnode ? mdev->devnode->cdev.owner : NULL;
> +	if (!mdev->devnode || !try_module_get(owner)) {
> +		mutex_unlock(&mdev->graph_mutex);
> +		return -ENODEV;
> +	}
> +	mutex_unlock(&mdev->graph_mutex);
> +
>  	if (mdev->ops->req_alloc)
>  		req = mdev->ops->req_alloc(mdev);
>  	else
>  		req = kzalloc_obj(*req);
> -	if (!req)
> +	if (!req) {
> +		module_put(owner);
>  		return -ENOMEM;
> +	}
>  
> +	req->owner = owner;
>  	req->mdev = mdev;
>  	req->state = MEDIA_REQUEST_STATE_IDLE;
>  	req->num_incomplete_objects = 0;
> @@ -337,6 +354,7 @@ int media_request_alloc(struct media_device *mdev, int *alloc_fd)
>  		mdev->ops->req_free(req);
>  	else
>  		kfree(req);
> +	module_put(owner);
>  
>  	return ret;
>  }
> diff --git a/include/media/media-request.h b/include/media/media-request.h
> index 43ed18c11b51..12fba39f2d06 100644
> --- a/include/media/media-request.h
> +++ b/include/media/media-request.h
> @@ -49,6 +49,7 @@ struct media_request_object;
>  /**
>   * struct media_request - Media device request
>   * @mdev: Media device this request belongs to
> + * @owner: Module owning the request callbacks, pinned until release returns
>   * @kref: Reference count
>   * @debug_str: Prefix for debug messages (process name:fd)
>   * @state: The state of the request
> @@ -64,6 +65,7 @@ struct media_request_object;
>   */
>  struct media_request {
>  	struct media_device *mdev;
> +	struct module *owner;
>  	struct kref kref;
>  	char debug_str[TASK_COMM_LEN + 11];
>  	enum media_request_state state;

-- 
Kind regards,

Sakari Ailus
